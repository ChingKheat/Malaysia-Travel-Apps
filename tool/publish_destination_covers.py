"""Publish the reviewed catalog assets after applying destination_covers.sql."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
from urllib.error import HTTPError
from urllib.parse import urlsplit
from urllib.request import HTTPRedirectHandler, Request, build_opener


class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self, *args):
        return None


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--verify-only", action="store_true", help="Check local files without a backend connection")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1] / "assets" / "destination_covers"
    rows = json.loads((root / "catalog.json").read_text(encoding="utf-8"))
    batches = []
    for row in rows:
        key = row["destination_id"]
        path = row["storage_path"]
        if not re.fullmatch(r"[a-z0-9_]+", key) or not re.fullmatch(r"malaysia/[a-z0-9_-]+\.webp", path):
            raise SystemExit("Invalid catalog path")
        data = (root / (key + ".webp")).read_bytes()
        if hashlib.sha256(data).hexdigest() != row["sha256"]:
            raise SystemExit("Checksum mismatch for " + key)
        batches.append((path, data))
    if args.verify_only:
        print(f"Verified {len(batches)} local WebP checksums.")
        return
    base = os.environ["SUPABASE_URL"].rstrip("/")
    url = urlsplit(base)
    if url.scheme != "https" or not url.hostname or url.username or url.password or url.path or url.query or url.fragment:
        raise SystemExit("Expected an HTTPS Supabase project origin")
    token = os.environ["SUPABASE_SERVICE_ROLE_KEY"]
    headers = {"Authorization": "Bearer " + token, "apikey": token, "Content-Type": "image/webp"}
    client = build_opener(NoRedirect())
    for path, data in batches:
        storage = base + "/storage/v1/object/"
        # POST without upsert preserves any object already at this path.
        try:
            with client.open(Request(storage + "destination-covers/" + path, data=data, headers=headers), timeout=45):
                pass
        except HTTPError as exc:
            if exc.code not in (400, 409):
                raise
            detail = json.loads(exc.read())
            if detail.get("error") != "Duplicate" and str(detail.get("statusCode")) != "409":
                raise
        with client.open(storage + "public/destination-covers/" + path, timeout=45) as response:
            if response.read(len(data) + 1) != data:
                raise SystemExit("Remote bytes differ for " + path)
        print("Verified remote object " + path)


if __name__ == "__main__":
    main()

