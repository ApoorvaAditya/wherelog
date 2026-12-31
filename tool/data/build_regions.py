"""Turns Natural Earth's 1:10m admin-1 regions into one map per country.

Python standard library only. The app never runs this; its output in
assets/maps/regions/ is committed. See tool/data/README.md.

Usage:
  python3 tool/data/build_regions.py <ne_dir> <world.json> <out_dir>

<ne_dir> holds ne_10m_admin_1_states_provinces.geojson (Natural Earth v5.1.2).
<world.json> is the app's world map, for the countries that get a file.

Output, for every country but the US with two regions or more:
  <CC>.json  x, y = longitude, latitude in thousandths of a degree
             ("scale": 1000), simplified to about a 1,500th of the
             country's size. A country across the antimeridian keeps its
             longitudes past 180. Rings as in build_maps.py. shapes[]: code
             (ISO 3166-2, or null for land with no valid code: drawn, not
             markable), en, es, polygons.
  index.json  {"countries": [CC, ...]}: the countries that have a file.
"""

import json
import math
import os
import re
import sys

FRAME = 1000
SCALE = 10
OUT_SCALE = 1000
CODE = re.compile(r"^([A-Z]{2})-[A-Z0-9]{1,3}$")
# Regions far from their country that the world map already has as places
# of their own (French Guiana is GF there, Svalbard SJ, Bonaire BQ): left
# out, so the country's map stays on the country.
SEPARATE = {
    "FR-GF", "FR-GP", "FR-MQ", "FR-RE", "FR-YT",
    "NL-BQ1", "NL-BQ2", "NL-BQ3", "NL-SX", "NO-21",
}


def rings_of(geometry):
    if geometry["type"] == "Polygon":
        return [geometry["coordinates"]]
    return geometry["coordinates"]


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


def area(ring):
    return abs(sum(x0 * y1 - x1 * y0 for (x0, y0), (x1, y1) in zip(ring, ring[1:] + ring[:1]))) / 2


def to_lonlat(q, unit, k, x0, y1):
    """Frame points (tenths of a point) back to thousandths of a degree."""
    out = []
    for x, y in q:
        pt = (round((x / SCALE / unit + x0) / k * OUT_SCALE),
              round((y1 - y / SCALE / unit) * OUT_SCALE))
        if not out or out[-1] != pt:
            out.append(pt)
    if len(out) > 1 and out[0] == out[-1]:
        out.pop()
    return out


def encode(ring):
    out, px, py = [], 0, 0
    for x, y in ring:
        out += [x - px, y - py]
        px, py = x, y
    return out


def main(ne_dir, world_path, out_dir):
    world = json.load(open(world_path))
    countries = {s["code"] for s in world["shapes"] if s.get("code")} - {"US"}
    features = json.load(open(os.path.join(ne_dir, "ne_10m_admin_1_states_provinces.geojson")))["features"]

    by_country = {}
    for f in features:
        p = f["properties"]
        code = p.get("iso_3166_2") or ""
        match = CODE.match(code)
        country = match.group(1) if match else (p.get("iso_a2") or "")
        if country not in countries or code in SEPARATE:
            continue
        entry = by_country.setdefault(country, {"shapes": {}, "backdrop": []})
        polys = rings_of(f["geometry"])
        if match:
            shape = entry["shapes"].setdefault(
                code, {"code": code, "en": p.get("name_en") or p["name"], "es": p.get("name_es") or p.get("name_en") or p["name"], "polygons": []})
            shape["polygons"] += polys
        else:
            entry["backdrop"] += polys

    os.makedirs(out_dir, exist_ok=True)
    written = []
    total = 0
    for country, entry in sorted(by_country.items()):
        if len(entry["shapes"]) < 2:
            continue
        everything = [p for s in entry["shapes"].values() for p in s["polygons"]] + entry["backdrop"]
        lons = [x for poly in everything for ring in poly for x, _ in ring]
        shift = max(lons) - min(lons) > 180
        def lon(x):
            return x + 360 if shift and x < 0 else x
        lats = [y for poly in everything for ring in poly for _, y in ring]
        mid = math.radians((max(lats) + min(lats)) / 2)
        k = math.cos(mid)
        xs = [lon(x) * k for poly in everything for ring in poly for x, _ in ring]
        x0, x1, y0, y1 = min(xs), max(xs), min(lats), max(lats)
        unit = FRAME / max(x1 - x0, y1 - y0)
        eps = 0.6  # points on the 1,000-point frame

        def project(poly):
            out = []
            for i, ring in enumerate(poly):
                pts = [((lon(x) * k - x0) * unit, (y1 - y) * unit) for x, y in ring]
                pts = simplify(pts, eps)
                q = []
                for x, y in pts:
                    pt = (round(x * SCALE), round(y * SCALE))
                    if not q or q[-1] != pt:
                        q.append(pt)
                if len(q) > 1 and q[0] == q[-1]:
                    q.pop()
                if len(q) < 3 or area(q) < (SCALE * 0.8) ** 2:
                    if i == 0:
                        return []
                    continue
                q = to_lonlat(q, unit, k, x0, y1)
                if len(q) < 3:
                    if i == 0:
                        return []
                    continue
                out.append(encode(q))
            return out

        shapes = []
        for code, s in sorted(entry["shapes"].items()):
            polys = [r for r in (project(p) for p in s["polygons"]) if r]
            if not polys:
                # Too small to see at this size: keep its largest part.
                biggest = max(s["polygons"], key=lambda p: area([(lon(x) * k, y) for x, y in p[0]]))
                pts = [(round(lon(x) * OUT_SCALE), round(y * OUT_SCALE)) for x, y in biggest[0]]
                polys = [[encode(pts[:-1] if pts[0] == pts[-1] else pts)]]
            shapes.append({"code": code, "en": s["en"], "es": s["es"], "polygons": polys})
        backdrop = [r for r in (project(p) for p in entry["backdrop"]) if r]
        if backdrop:
            shapes.append({"code": None, "en": "", "polygons": backdrop})
        text = json.dumps({"scale": OUT_SCALE, "shapes": shapes}, ensure_ascii=False, separators=(",", ":"))
        with open(os.path.join(out_dir, f"{country}.json"), "w") as out:
            out.write(text)
        total += len(text)
        written.append(country)
    with open(os.path.join(out_dir, "index.json"), "w") as out:
        json.dump({"countries": written}, out, separators=(",", ":"))
    print(f"{len(written)} countries, {total / 1e6:.2f} MB")


if __name__ == "__main__":
    main(*sys.argv[1:])
