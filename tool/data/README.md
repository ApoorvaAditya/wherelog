# Map data

Conversions, Python standard library only. The app never runs them; their
output in `assets/maps/` is committed.

The shapes are Natural Earth v5.1.2 (public domain): countries at 1:50m
("map units", merged by ISO code), US states at 1:50m and US counties at
1:10m. US maps use an Albers USA projection with Alaska and Hawaii in insets.

```bash
mkdir -p /tmp/ne && cd /tmp/ne
base=https://raw.githubusercontent.com/nvkelso/natural-earth-vector/v5.1.2/geojson
for f in ne_50m_admin_0_map_units ne_50m_admin_0_countries \
         ne_50m_admin_1_states_provinces ne_10m_admin_2_counties \
         ne_10m_admin_1_states_provinces ne_10m_populated_places; do
  curl -L -o $f.geojson $base/$f.geojson
done
cd -
python3 tool/data/build_maps.py /tmp/ne assets/maps
python3 tool/data/build_regions.py /tmp/ne assets/maps/world.json assets/maps/regions
python3 tool/data/build_cities.py /tmp/ne assets/maps assets/maps/cities.json
```

`build_cities.py` keeps the populated places that have a GeoNames id and
files each under the US county or the region that holds it (on the bundled
maps), or under its country. Run it after the other two.

`build_regions.py` writes one map per country (but the US) with two
first-level regions or more, from the 1:10m admin-1 layer, simplified to fit
a phone screen, and `regions/index.json` listing them. Regions that the world
map already has as places of their own (French Guiana, Réunion, Svalbard and
a few more) are left out of their country's map.
