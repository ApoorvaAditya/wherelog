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
  us_states.json  x, y = tenths of a point on a 975 x 610 Albers USA map
                  (Alaska and Hawaii moved into insets), like d3's
                  geoAlbersUsa. shapes[]: fips (2 digits), en, es, polygons.
  us_counties.json  the same frame. shapes[]: fips (5 digits), en, polygons.
"""

import json
import math
import os
import sys

WORLD_SCALE = 100
US_SCALE = 10
US_WIDTH, US_HEIGHT = 975, 610
# 50 states and DC: Albers USA has no frame for the territories.
US_STATES = {
    "01", "02", "04", "05", "06", "08", "09", "10", "11", "12", "13", "15",
    "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27",
    "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39",
    "40", "41", "42", "44", "45", "46", "47", "48", "49", "50", "51", "53",
    "54", "55", "56",
}


# --- Albers USA, as d3-geo's geoAlbersUsa (scale 1070, translate 480, 250,
# here moved by 7.5, 55 so the frame is 975 x 610 like us-atlas).

def conic_equal_area(parallels):
    y0, y1 = (math.radians(p) for p in parallels)
    sy0 = math.sin(y0)
    n = (sy0 + math.sin(y1)) / 2
    c = 1 + sy0 * (2 * n - sy0)
    r0 = math.sqrt(c) / n

    def raw(lam, phi):
        r = math.sqrt(max(c - 2 * n * math.sin(phi), 0)) / n
        lam *= n
        return r * math.sin(lam), r0 - r * math.cos(lam)

    return raw


def projection(rotate, center, parallels, scale, translate):
    raw = conic_equal_area(parallels)
    cx, cy = raw(math.radians(center[0]), math.radians(center[1]))
    dx = translate[0] - cx * scale
    dy = translate[1] + cy * scale

    def project(lng, lat):
        lam = math.radians(((lng + rotate + 180) % 360) - 180)
        x, y = raw(lam, math.radians(lat))
        return x * scale + dx, dy - y * scale

    return project


K = 1070
T = (480 + 7.5, 250 + 55)
LOWER48 = projection(96, (-0.6, 38.7), (29.5, 45.5), K, T)
ALASKA = projection(154, (-2, 58.5), (55, 65), 0.35 * K,
                    (T[0] - 0.307 * K, T[1] + 0.201 * K))
HAWAII = projection(157, (-3, 19.9), (8, 18), K,
                    (T[0] - 0.205 * K, T[1] + 0.212 * K))


def albers_usa(state):
    return {"02": ALASKA, "15": HAWAII}.get(state, LOWER48)


# --- Rings

def polygons_of(geometry):
    if geometry["type"] == "Polygon":
        return [geometry["coordinates"]]
    if geometry["type"] == "MultiPolygon":
        return geometry["coordinates"]
    raise ValueError(geometry["type"])


def encode_ring(ring, to_point):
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


def encode_polygons(geometry, to_point):
    out = []
    for polygon in polygons_of(geometry):
        rings = [encode_ring(ring, to_point) for ring in polygon]
        if rings[0] is None:
            continue
        out.append([ring for ring in rings if ring is not None])
    return out


def world_point(lng, lat):
    return round(lng * WORLD_SCALE), round(lat * WORLD_SCALE)


def us_point(state):
    project = albers_usa(state)

    def point(lng, lat):
        x, y = project(lng, lat)
        return round(x * US_SCALE), round(y * US_SCALE)

    return point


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
            "polygons": encode_polygons(feature["geometry"], us_point(fips)),
        })
    if {s["fips"] for s in shapes} != US_STATES:
        raise ValueError("missing states")
    return {"width": US_WIDTH, "height": US_HEIGHT,
            "shapes": sorted(shapes, key=lambda s: s["fips"])}


def build_counties(ne_dir):
    shapes = []
    for feature in load(ne_dir, "ne_10m_admin_2_counties.geojson"):
        p = feature["properties"]
        fips = p["CODE_LOCAL"]
        if fips[:2] not in US_STATES:
            continue
        polygons = encode_polygons(feature["geometry"], us_point(fips[:2]))
        if polygons:
            shapes.append({"fips": fips, "en": p["NAME_EN"] or p["NAME"],
                           "polygons": polygons})
    return {"width": US_WIDTH, "height": US_HEIGHT,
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
