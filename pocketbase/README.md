# Sync server

Wherelog syncs marks through a [PocketBase](https://pocketbase.io) server
(v0.23 or later). Sync is optional: a build without `SYNC_URL` keeps
everything on the device and shows no sign-in.

## What the server holds

- `users`: PocketBase's own auth collection, with email and password.
- `visits`: one row per person and place, created by the migration in
  `pb_migrations/`. Each row is a mark as the app stores it: `uid`, `place`
  (for example `us-county:17031`), `level`, `source`, `date`, `changed_at`
  (when the mark last changed on a device) and `removed` (a cleared mark).
  The rules let people read and write only their own rows.

## How sync works

The app reads the person's rows, then its own marks, and keeps, for each
place, the mark changed last; on a tie it keeps its own. It saves what came
in and sends what is new. Clearing a place is a change like any other, so it
reaches other devices.

## Running it

1. Run PocketBase with this folder's `pb_migrations` (copy it next to the
   `pocketbase` binary, or pass `--migrationsDir`); the `visits` collection
   is created on start.
2. In the PocketBase dashboard, under the `users` collection, choose whether
   sign-ups need a verified email. If they do, the app asks people to
   confirm their email before it signs them in.
3. Build the app with `SYNC_URL` set to the server's `https` address, in
   `config/<environment>.json`.
