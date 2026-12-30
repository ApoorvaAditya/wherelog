"""Turns Natural Earth's 1:10m populated places into Wherelog's city list.

Python standard library only. The app never runs this; its output,
assets/maps/cities.json, is committed. See tool/data/README.md.

Usage:
  python3 tool/data/build_cities.py <ne_dir> <maps_dir> <out_file>

<ne_dir> holds, from Natural Earth v5.1.2:
  ne_10m_populated_places.geojson         the cities
  ne_10m_admin_2_counties.geojson         US counties, to file US cities
  ne_10m_admin_1_states_provinces.geojson regions, to file other cities
<maps_dir> is assets/maps: a city goes under a region only when that
region is on its country's regions map, and under its country only when
the country is on the world map.

Output: {"cities": [{"id", "en", "es", "in", "where_en", "where_es", "lat",
"lon"}, ...]}, largest first. where_en and where_es name what the city is
filed under, such as "Cook, Illinois"; es and where_es are left out where
they are the same as English. id is the GeoNames id; "in" is what the city is filed under: a US
county's 5-digit FIPS code, a region's ISO 3166-2 code, or a country's
ISO 3166-1 alpha-2 code when no region holds it (the region that
holds the point wins over the city's own country field); lat and lon are degrees
to two decimals.
"""

import json
import os
import sys


def polygons_of(geometry):
    if geometry["type"] == "Polygon":
        return [geometry["coordinates"]]
    return geometry["coordinates"]


def bbox(polys):
    xs = [x for poly in polys for x, _ in poly[0]]
    ys = [y for poly in polys for _, y in poly[0]]
    return min(xs), min(ys), max(xs), max(ys)


def inside(polys, x, y):
    hit = False
    for poly in polys:
        for ring in poly:
            j = len(ring) - 1
            for i in range(len(ring)):
                xi, yi = ring[i]
                xj, yj = ring[j]
                if (yi > y) != (yj > y) and x < (xj - xi) * (y - yi) / (yj - yi) + xi:
                    hit = not hit
                j = i
    return hit


def areas(features, key):
    out = []
    for f in features:
        code = key(f["properties"])
        if code:
            polys = polygons_of(f["geometry"])
            out.append((code, bbox(polys), polys))
    return out


def find(candidates, x, y):
    for code, (x0, y0, x1, y1), polys in candidates:
        if x0 <= x <= x1 and y0 <= y <= y1 and inside(polys, x, y):
            return code
    return None


def main(ne_dir, maps_dir, out_file):
    load = lambda name: json.load(open(os.path.join(ne_dir, name)))["features"]
    world_shapes = {s["code"]: s for s in json.load(open(os.path.join(maps_dir, "world.json")))["shapes"] if s.get("code")}
    world = set(world_shapes)
    county_shapes = {s["fips"]: s for s in json.load(open(os.path.join(maps_dir, "us_counties.json")))["shapes"]}
    counties = set(county_shapes)
    state_shapes = {s["fips"]: s for s in json.load(open(os.path.join(maps_dir, "us_states.json")))["shapes"]}
    region_shapes = {}
    index = json.load(open(os.path.join(maps_dir, "regions", "index.json")))["countries"]
    regions_on_map = {}
    for country in index:
        shapes = json.load(open(os.path.join(maps_dir, "regions", f"{country}.json")))["shapes"]
        regions_on_map[country] = {s["code"] for s in shapes if s.get("code")}
        region_shapes.update({s["code"]: s for s in shapes if s.get("code")})

    def where(parent, lang):
        def name(shape):
            return shape.get(lang) or shape["en"]
        if parent.isdigit():
            return f"{name(county_shapes[parent])}, {name(state_shapes[parent[:2]])}"
        if "-" in parent:
            return f"{name(region_shapes[parent])}, {name(world_shapes[parent[:2]])}"
        return name(world_shapes[parent])

    county_areas = areas(load("ne_10m_admin_2_counties.geojson"),
                         lambda p: p["CODE_LOCAL"] if p["CODE_LOCAL"] in counties else None)
    region_areas = {}
    for code, box, polys in areas(load("ne_10m_admin_1_states_provinces.geojson"),
                                  lambda p: p.get("iso_3166_2") or None):
        country = code[:2]
        if code in regions_on_map.get(country, ()):
            region_areas.setdefault(country, []).append((code, box, polys))

    every_region = [area for country in region_areas.values() for area in country]
    cities, seen = [], set()
    for f in sorted(load("ne_10m_populated_places.geojson"), key=lambda f: -(f["properties"]["POP_MAX"] or 0)):
        p = f["properties"]
        gid, country = p.get("GEONAMESID") or 0, p.get("ISO_A2") or ""
        if gid <= 0 or gid in seen or country not in world:
            continue
        x, y = f["geometry"]["coordinates"]
        if country == "US":
            parent = find(county_areas, x, y)
            if parent is None:
                continue  # Territories and cities outside every county.
        else:
            # The region that holds the point decides, even where the city's
            # own country field disagrees with it (as for Crimea).
            parent = (find(region_areas.get(country, []), x, y)
                      or find(every_region, x, y) or country)
        seen.add(gid)
        en = p.get("NAME_EN") or p["NAME"]
        city = {"id": gid, "en": en, "in": parent, "where_en": where(parent, "en"),
                "lat": round(y, 2), "lon": round(x, 2)}
        # Spanish only where it differs from English.
        if (p.get("NAME_ES") or en) != en:
            city["es"] = p["NAME_ES"]
        if where(parent, "es") != city["where_en"]:
            city["where_es"] = where(parent, "es")
        cities.append(city)
    with open(out_file, "w") as out:
        json.dump({"cities": cities}, out, ensure_ascii=False, separators=(",", ":"))
    print(f"{len(cities)} cities, {os.path.getsize(out_file) / 1e6:.2f} MB")


if __name__ == "__main__":
    main(*sys.argv[1:])
