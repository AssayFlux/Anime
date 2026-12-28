#!/usr/bin/env python3
"""Validate the high-detail artwork gate before a final film render."""
import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "Animation/GodotProject/assets/asset_manifest.json"

def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--require-approved", action="store_true",
                        help="Fail unless all final artwork is approved and present.")
    args = parser.parse_args()
    data = json.loads(MANIFEST.read_text(encoding="utf-8"))
    assets = data.get("assets", [])
    if not assets:
        raise SystemExit("FAIL: artwork manifest contains no required assets")
    missing = []
    pending = []
    for asset in assets:
        if asset.get("status") != "approved" or asset.get("approved") is not True:
            pending.append(asset["id"])
        paths = [asset.get("source", ""), *asset.get("exports", [])]
        for relative in paths:
            if not relative or not (ROOT / relative).is_file():
                missing.append(f'{asset["id"]}: {relative or "(missing path)"}')
    print(f"Artwork groups: {len(assets)}")
    print(f"Approved: {len(assets) - len(pending)}")
    print(f"Pending approval: {', '.join(pending) if pending else 'none'}")
    print(f"Missing source/export files: {len(missing)}")
    for item in missing:
        print(f"  - {item}")
    if args.require_approved and (pending or missing or data.get("final_render_authorized") is not True):
        print("FAIL: final-quality render is locked until artwork is complete, approved and authorized.")
        return 1
    if not args.require_approved:
        print("PASS: artwork status recorded; current procedural preview remains a blockout.")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
