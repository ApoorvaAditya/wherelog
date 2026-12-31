"""Turns Natural Earth (public domain, v5.1.2) into Wherelog's map assets.

Python standard library only. The app never runs this; its output in
assets/maps/ is committed. See tool/data/README.md for the download commands.

Usage:
  python3 tool/data/build_maps.py <ne_dir> <out_dir>

<ne_dir> holds the Natural Earth GeoJSON files:
  ne_50m_admin_0_map_units.geojson    shapes of the world
  ne_50m_admin_0_countries.geojson    country names (en, es)
  ne_50m_admin_1_states_provinces.geojson  US states
  ne_10m_admin_2_counties.geojson     US counties

Output (every ring: flat [x, y, dx, dy, ...], first pair absolute, the rest
deltas; the first ring of a polygon is its outline, the others are holes):
  world.json      x, y = longitude, latitude in hundredths of a degree.
                  shapes[]: code (ISO 3166-1 alpha-2, or null for land that
                  no country code covers: drawn, not markable), en, es,
                  polygons.
  us_states.json  x, y = longitude, latitude in thousandths of a degree
                  ("scale": 1000), simplified to about 500 m.
                  shapes[]: fips (2 digits), en, es, polygons.
  us_counties.json  the same units, simplified to about 150 m.
                  shapes[]: fips (5 digits), en, polygons.

Every map is in longitude and latitude, so one globe draws them all; the app
projects the US onto Albers USA itself where it prints a flat US map.
"""

import json
import math
import os
import sys

WORLD_SCALE = 100
US_SCALE = 1000
STATE_EPS = 0.005  # degrees
COUNTY_EPS = 0.0015
# 50 states and DC; the territories are places on the world map.
US_STATES = {
    "01", "02", "04", "05", "06", "08", "09", "10", "11", "12", "13", "15",
    "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27",
    "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39",
    "40", "41", "42", "44", "45", "46", "47", "48", "49", "50", "51", "53",
    "54", "55", "56",
}


# --- Simplification


def simplify(points, eps):
    """Douglas-Peucker on a closed ring, keeping its first point."""
    if len(points) < 4:
        return points
    keep = [False] * len(points)
    keep[0] = keep[-1] = True
    stack = [(0, len(points) - 1)]
    while stack:
        a, b = stack.pop()
        ax, ay = points[a]
        bx, by = points[b]
        dx, dy = bx - ax, by - ay
        length = math.hypot(dx, dy)
        best, index = -1.0, -1
        for i in range(a + 1, b):
            px, py = points[i]
            if length == 0:
                d = math.hypot(px - ax, py - ay)
            else:
                d = abs(dy * px - dx * py + bx * ay - by * ax) / length
            if d > best:
                best, index = d, i
        if best > eps:
            keep[index] = True
            stack += [(a, index), (index, b)]
    return [p for p, k in zip(points, keep) if k]


# --- Rings

def polygons_of(geometry):
    if geometry["type"] == "Polygon":
        return [geometry["coordinates"]]
    if geometry["type"] == "MultiPolygon":
        return geometry["coordinates"]
    raise ValueError(geometry["type"])


def encode_ring(ring, to_point, eps=0):
    if eps:
        ring = simplify(ring, eps)
    points = []
    for lng, lat in ring:
        point = to_point(lng, lat)
        if not points or points[-1] != point:
            points.append(point)
    if len(points) > 1 and points[0] == points[-1]:
        points.pop()  # The app closes rings itself.
    if len(points) < 3:
        return None
    flat = list(points[0])
    for (x0, y0), (x1, y1) in zip(points, points[1:]):
        flat += [x1 - x0, y1 - y0]
    return flat


def encode_polygons(geometry, to_point, eps=0):
    out = []
    for polygon in polygons_of(geometry):
        rings = [encode_ring(ring, to_point, eps) for ring in polygon]
        if rings[0] is None:
            continue
        out.append([ring for ring in rings if ring is not None])
    return out


def world_point(lng, lat):
    return round(lng * WORLD_SCALE), round(lat * WORLD_SCALE)


def us_point(lng, lat):
    return round(lng * US_SCALE), round(lat * US_SCALE)


def load(ne_dir, name):
    with open(os.path.join(ne_dir, name), encoding="utf-8") as f:
        return json.load(f)["features"]


def code_of(properties):
    code = properties.get("ISO_A2_EH") or properties.get("ISO_A2")
    return code if code and len(code) == 2 and code.isalpha() else None


def build_world(ne_dir):
    names = {}
    for feature in load(ne_dir, "ne_50m_admin_0_countries.geojson"):
        p = feature["properties"]
        code = code_of(p)
        if code:
            names[code] = (p["NAME_EN"] or p["NAME"], p["NAME_ES"] or p["NAME"])
    shapes = {}
    for feature in load(ne_dir, "ne_50m_admin_0_map_units.geojson"):
        p = feature["properties"]
        code = code_of(p)
        en, es = names.get(code, (p["NAME_EN"] or p["NAME"], p["NAME_ES"] or p["NAME"]))
        key = code or "~" + p["NAME"]
        shape = shapes.setdefault(
            key, {"code": code, "en": en, "es": es, "polygons": []}
        )
        shape["polygons"] += encode_polygons(feature["geometry"], world_point)
    return {"shapes": sorted(shapes.values(), key=lambda s: s["code"] or "~")}


def build_states(ne_dir):
    shapes = []
    for feature in load(ne_dir, "ne_50m_admin_1_states_provinces.geojson"):
        p = feature["properties"]
        if p["iso_a2"] != "US":
            continue
        fips = p["fips"][2:]
        if fips not in US_STATES:
            continue
        shapes.append({
            "fips": fips,
            "en": p["name_en"] or p["name"],
            "es": p["name_es"] or p["name"],
            "polygons": encode_polygons(feature["geometry"], us_point, STATE_EPS),
        })
    if {s["fips"] for s in shapes} != US_STATES:
        raise ValueError("missing states")
    return {"scale": US_SCALE,
            "shapes": sorted(shapes, key=lambda s: s["fips"])}


def build_counties(ne_dir):
    shapes = []
    for feature in load(ne_dir, "ne_10m_admin_2_counties.geojson"):
        p = feature["properties"]
        fips = p["CODE_LOCAL"]
        if fips[:2] not in US_STATES:
            continue
        polygons = (encode_polygons(feature["geometry"], us_point, COUNTY_EPS)
                    or encode_polygons(feature["geometry"], us_point))
        if polygons:
            shapes.append({"fips": fips, "en": p["NAME_EN"] or p["NAME"],
                           "polygons": polygons})
    return {"scale": US_SCALE,
            "shapes": sorted(shapes, key=lambda s: s["fips"])}


def write(path, data):
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, separators=(",", ":"))
        f.write("\n")


def main(ne_dir, out_dir):
    os.makedirs(out_dir, exist_ok=True)
    write(os.path.join(out_dir, "world.json"), build_world(ne_dir))
    write(os.path.join(out_dir, "us_states.json"), build_states(ne_dir))
    write(os.path.join(out_dir, "us_counties.json"), build_counties(ne_dir))


if __name__ == "__main__":
    main(*sys.argv[1:])
