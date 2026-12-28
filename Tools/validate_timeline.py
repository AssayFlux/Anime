#!/usr/bin/env python3
"""Validate locked film specification and continuity assets."""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SPEC = ROOT / "Production" / "FilmSpecification.json"
REQUIRED = [
    "Production/Story/CompleteStoryTreatment.md",
    "Production/CharacterDesign/CharacterBible.md",
    "Production/CharacterDesign/CharacterConsistencyRules.md",
    "Animation/GodotProject/project.godot",
    "Animation/GodotProject/scenes/Main.tscn",
    "Animation/GodotProject/scripts/film.gd",
]

def main() -> int:
    data = json.loads(SPEC.read_text(encoding="utf-8"))
    print("Specification JSON parsed.")
    # Check known locked values without depending on incidental JSON key naming.
    raw = json.dumps(data).lower()
    checks = {
        "210-second runtime": data.get("runtime_seconds") == 210 and data.get("runtime_timecode") == "00:03:30",
        "60 FPS": "60" in raw,
        "1920x1080": "1920" in raw and "1080" in raw,
        "12600-frame output": data.get("total_frames") == 12600 and data.get("frame_range_inclusive", {}).get("end") == 12599,
    }
    failed = False
    for label, ok in checks.items():
        print(f"{'PASS' if ok else 'FAIL'}: {label}")
        failed |= not ok
    for relative in REQUIRED:
        exists = (ROOT / relative).is_file()
        print(f"{'PASS' if exists else 'FAIL'}: {relative}")
        failed |= not exists
    script = (ROOT / "Animation/GodotProject/scripts/film.gd").read_text(encoding="utf-8")
    for token in ("const FPS := 60", "const TOTAL_FRAMES := 12600", "const WIDTH := 1920", "const HEIGHT := 1080", "const DURATION := 210.0"):
        ok = token in script
        print(f"{'PASS' if ok else 'FAIL'}: Godot timeline constant {token}")
        failed |= not ok
    return 1 if failed else 0

if __name__ == "__main__":
    raise SystemExit(main())
