# My Trips destination covers

## Publishing to Supabase

1. Run `docs/database/destination_covers.sql` in the target project's SQL Editor as a database administrator. The migration seeds 15 catalog records and configures both storage buckets. Rerunning it preserves existing catalog edits and itineraries.
2. On a trusted backend workstation, set `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` for the target project. Run `python tool/publish_destination_covers.py` from the repository. It validates all local checksums, uploads missing WebPs, and compares the public bytes with each local file. Use `--verify-only` for a local integrity check. Keep these credentials outside Flutter configuration.
3. Sign in on a device, choose a private photo on a saved trip, then open the trip on a second device with the same account. Test restoration and offline reopening. Storage and Data API permissions should also be checked against the project's deployed policies.

## Catalog and credits

`assets/destination_covers/catalog.json` records each original Wikimedia Commons file page, photographer, reuse license, license URL, attribution, storage path and SHA-256 digest. All 15 photos are resized WebP renditions. The information button on a displayed photo shows the attribution and URLs. Share-alike photographs retain the license in their catalog record.

The canonical destination ID is the primary key. Older itineraries use a normalized name, and multi-city trips use the first leg by sequence. An administrator can add a destination by uploading its reviewed WebP to `destination-covers/malaysia/` and inserting the catalog record. When replacing a photo, upload to a new object path and update the row, including its credits and checksum. The catalog refreshes at most once every 12 hours after a successful fetch. Clients share image files by digest. The bundled releases work on a first offline launch.

## Personal covers and offline sync

Saved trips and local drafts keep their cover choice in the existing itinerary preferences JSON. The existing save transaction and owner checks apply. Leaving the choice empty restores automatic selection. Drafts remain local until saved. A generated plan without a saved trip ID first receives an automatic cover.

The private bucket uses owner-prefixed, content-addressed object names. The client resizes picker images, checks their JPEG, PNG or WebP signatures, validates decodability and dimensions, and enforces the 2 MiB limit. Storage also restricts object size and declared MIME type. A pending upload follows the existing per-user itinerary journal and retries before cloud save. Resetting the selection releases the trip's reference. Other trips may share the same object; removing unreferenced private objects is a backend retention task.

If two trips overlap, the collection features one and keeps the other accessible in Upcoming. The featured card shows the travel day and progress through visited stops. Trips without recorded stops use elapsed itinerary days.

