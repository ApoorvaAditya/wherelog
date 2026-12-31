# Wherelog handoff

Written Dec 31, 2026 for a fresh Claude Code session. Apoorva stopped the
agent build and is taking the work over in Claude Code. Read `AGENTS.md`
first: it holds the template's rules (DDD layers, freezed value objects,
hooks only, typed routes, injectable, no `!`/`as`/`throw`/`late` in `lib`,
every string an ARB key, 100% coverage, goldens).

## Goal

Wherelog tracks every place you've been: countries, US states, US counties,
other countries' first-level regions and cities, each at one of five visit
levels. It's for Apoorva's own use first, then the App Store and Play Store.
It runs on iPhone, Android and web.

## Requirements (stated Dec 29)

- Levels: countries, US states, US counties, cities, other countries' regions.
- Visit levels, highest first: lived, stayed overnight, visited, passed
  through, airport only. Passed through and airport only are saved and shown,
  but don't count as visited.
- City marks roll up to county, state and country. Hand edits are allowed.
  Decision: a hand edit on a parent wins over its rolled-up level, even a
  lower one.
- Marking: manual marking plus background location (significant location
  change). Places found by location go to a review list to confirm a level.
  No photo scan.
- One mark per place for now, but the data model stores visit records with
  an optional date and shows the highest level, so a visit log is easy later.
- Stats: counts and percentages, map views, a shareable map image and
  milestones.
- Setup: Apoorva's Flutter template (flutter_app_template), PocketBase,
  offline first with its own sync where the latest edit wins, optional
  sign-in. Map shapes are bundled in the app so it works offline.
- PRs: merge once checks pass without waiting for review; Apoorva reviews the
  app at the end. Squash-merge with a conventional-commit PR title, rebase
  onto main first if behind, and delete the branch after merging.

## The Dec 31 redesign (Apoorva's words, verbatim)

> Ok so for this app, the main thing is that I want to have something very
> very similar to Skratch (check its design for ux) but with the following
> features -
> 1. I like the palette and design picked, let's not stray from that. We are
> using liquid glass in many places where something close to the design
> would be nicer.
> 2. Instead of the Separte Tabs for the world, states, counties, cities. It
> should be in one globe. It will work like this - The globe will open at hte
> country level. When I click one a country it should zoom to bring the whoel
> country in view. It should show an outlien around the country. A short
> drawer should open from the bottom and it will have the options for
> visited, lived, pass through etc that the user can select. It should be a
> row of icon buttons with labels - mainly the icons are driving the. The
> regions are not filled in with solid color. Check the design, it asks for
> dots and strips and hashes etc, instead of the current implementation fo
> solid colors. It should also show the regions of the country now. The user
> can click on the region and it will have the same experience as the . If
> the regions is a US state, it hsould show the counties at this point, same
> experience. Places is where this will be differnet - each place is a pin.
> While the same options show, there's no area to show with the pin, but
> just zoom in the map around that area
> 3. While the globe is drawn blue, the background should be a darker color,
> not also blue
> 4. If it's easier, you may use the ios globe and stuff, but the aesthetic
> does not change so make sure that it is comptible with our design
> 4. Have a search button, where the user can literally search up ANY place
> that may show up on google maps, and have that same experience as for the
> regions, counties etc.
> 5. If we are goign with drawn globe, it should have teh physics of the
> applle globe, with flinging and zoom and everything etv
> 6. Use the font and design language noted in the design, i see you are not
> using that rn

Design reference: the "Wherelog app design" page,
https://claude.ai/artifact/4SspbNNyWTYZG34zG9ve5n. Use the original design,
not the "Polish pass, Dec 30" table on that page: Apoorva put the polish pass
on hold. Key tokens from it:

- Paper ultramarine `#1D2BD0`, deep `#14209E`, tile (unmarked land)
  `#3443E6`, paper white `#F7F4FF`, haze `#C4C9FF`, pink `#FF4FB3` (levels
  that count), yolk `#FFE24A` (levels that don't), night `#0B1270`, pink ink
  for small text `#FFA6DA`.
- One texture per level, on a 4pt cell rotated 45°: lived solid pink; stayed
  overnight dense pink dots (r 1.45); visited sparse pink dots (r 0.8);
  passed through yellow stripes; airport only a yellow outline. The page has
  Dart for caching one `ImageShader` per level. `Picture.toImageSync` makes
  that synchronous inside a painter.
- Type: Unbounded (display and numbers), DM Sans (body), DM Mono (percent and
  dates). Bundle them as assets. They're on Google Fonts under the OFL.
- Radii 12/14/24/28/999; spacing 4/8/12/16/24/40; no shadows except review
  cards. Motion: ink 260ms, roll-up 520ms, zoom 480ms, ease
  `Cubic(0.22, 1, 0.36, 1)`; reduce-motion means instant changes.
- Layout on the page: three tabs in a paper pill at the bottom (Map, Review
  with a pink count, Stats); settings and sign-in behind an avatar on Stats.
  The redesign above replaces the separate map tabs with one globe.

Skratch: its store page only says that tapping a region or pin opens a
zoomed panel, pins cluster, and there is search. Apoorva's list above is the
real spec.

## What's built and merged into main

PRs 5 to 16 are merged. Main is at `dca7760`.

- #5 scaffold and data model, #6 places screen (drawn orthographic globe for
  the world, flat US states and counties maps, list, level sheet).
- #7 removed the template's sample screens, #8 stats, #9 other countries'
  regions (196 countries from Natural Earth 1:10m admin-1), #10 cities
  (Natural Earth populated places, filed under county, region or country),
  #11 milestones, #12 share print image (app_share package), #13 background
  location with a review list (geolocator; country by point in polygon on the
  world map, nearest city within 25 km for the finer place).
- #14 kept cleared marks as tombstones and merged by last edit, #15 PocketBase
  sign-in and sync remote, #16 the sign-in screen and sync after every change.

Packages added beyond the template: geolocator, pocketbase, http, and the
template's own app_auth and app_share.

Map data scripts are in `tool/data/` (Python standard library only; see its
README for the Natural Earth download commands).

## Open branch: `wherelog-lonlat` (half done, no PR)

This is the first step of the redesign, so that one globe can draw every
level. It's committed and pushed with this file. It has no PR.

Done on the branch:

- `tool/data/build_maps.py` now writes US states and counties in longitude
  and latitude (thousandths of a degree, `"scale": 1000`, simplified about
  500 m for states and 150 m for counties) instead of Albers USA points.
- `tool/data/build_regions.py` writes each country's regions in longitude and
  latitude the same way (`"scale": 1000`); a country across the antimeridian
  keeps longitudes past 180.
- `assets/maps/us_states.json`, `us_counties.json` and `regions/*.json` are
  regenerated. `world.json` and `cities.json` didn't change.
- `PlaceMapModel` reads the file's `scale` (default 100 for the world).
- New `presentation/widgets/flat_projection.dart`: plate carrée for the
  world, Albers USA (a Dart port of d3's `geoAlbersUsa`, with the Alaska and
  Hawaii insets) for US maps, and a cosine-squeezed plate carrée for regions.
  `FlatPlaceMap` and the share print use it, so the current flat screens
  still draw.

Not done on the branch:

- Tests aren't updated or run. `dart analyze` passes. Likely failures:
  `map_print_test.dart` (the "other maps are drawn as they are" case), any
  model or repository test with fixture rings in the old units, and goldens
  of the US and region maps. Run the full check list below.
- Location lookups could now use the US and region maps directly; they still
  only use the world map plus the nearest city.

## What's left of the redesign

Suggested order, one PR each:

1. Finish `wherelog-lonlat`: tests and goldens, then merge.
2. Design foundation: bundle the three fonts and set the text theme from the
   design; a darker, non-blue background around the globe (the blue stays on
   the globe itself); restyle `AdaptiveButton`, `AdaptiveIconButton` and
   `AdaptiveSegmentedControl` in `lib/design_system/` as design pills instead
   of `cupertino_native_better`'s Liquid Glass (`CNButton`,
   `CNSegmentedControl`). Their tests check for the CN widgets on Apple
   platforms, so update those too.
3. Patterned inks: replace the solid colours in `map_ink.dart` and
   `MapInks` with one cached `ImageShader` per level, as above.
4. One globe: a camera (centre longitude, latitude, zoom) on the existing
   `GlobeProjection`, with pan, pinch, double-tap zoom and fling with inertia
   (a `FrictionSimulation`), and an animated fly-to that fits a shape's
   bounds. Cull shapes by bounds when zoomed in. Drill down on taps: world,
   then a country (fit, outline, its regions drawn), then a region; a US
   state shows its counties. Cities are pins; tapping one zooms around it.
   Tapping the sea or a back control zooms out one level.
5. Bottom drawer: short, paper white, radius 28, with the place's name and a
   row of icon buttons with labels for the five levels, plus clear. It
   replaces `PlaceSheet` and the segmented map tabs in `places_view.dart`.
6. Search: bundled places first (countries, regions, states, counties,
   cities), opening the same zoom and drawer. "Any place on Google Maps"
   needs an online place search, and the choice of provider is Apoorva's
   because most need a key, an account or money. Options: Google Places
   (key and billing account, a monthly free allowance), Mapbox Search (key,
   free tier), Apple MapKit's `MKLocalSearch` (no key, iOS and macOS only),
   or OpenStreetMap's Photon or Nominatim (no key, fair-use limits). A
   searched place that isn't a bundled one needs a new `PlaceRef` kind with
   a name and a point, shown as a pin.

## Known issues and notes

- Sync is off. No PocketBase server exists and `SYNC_URL` is empty in
  `config/*.json`, so marks stay on the device. Apoorva said "Not yet" to
  hosting one on Dec 30. `pocketbase/README.md` and `pocketbase/pb_migrations/`
  describe the setup. Sync has only been tested against a fake HTTP client.
- CI: the Linux integration job needs a session bus and an unlocked keyring
  for the secure storage test. The workflow runs it under `dbus-run-session`
  with `gnome-keyring`. Without them the keystore test hangs and the runner
  reports "No tests were found".
- After `build_runner`, always run `dart format lib test packages tool`: the
  packages' generated `.module.dart` files must be committed formatted, or
  the verify job fails.
- Open PRs #1 to #4 are Dependabot updates from before this work; they were
  left alone.
- Old feature branches (`wherelog-scaffold` through `wherelog-account`) are
  merged and can be deleted.

## Check list before each merge

```bash
flutter gen-l10n
dart run build_runner build --workspace --delete-conflicting-outputs
dart format lib test packages tool
flutter test --update-goldens --tags golden   # only when a golden should change
flutter test --coverage && dart run tool/check_coverage.dart coverage/lcov.info 100 packages/
dart format --output=none --set-exit-if-changed lib test integration_test packages tool
dart analyze --fatal-infos
dart run bloc_tools:bloc lint .
```

## Next step

Check out `wherelog-lonlat`, run the check list, fix the failing tests and
goldens, open its PR and merge it. Then start the design foundation PR.
