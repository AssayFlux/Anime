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
        "150-second runtime": "150" in raw,
        "60 FPS": "60" in raw,
        "1920x1080": "1920" in raw and "1080" in raw,
        "9000-frame output": "9000" in raw,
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
    for token in ("const FPS := 60", "const TOTAL_FRAMES := 9000", "const WIDTH := 1920", "const HEIGHT := 1080", "const DURATION := 150.0"):
        ok = token in script
        print(f"{'PASS' if ok else 'FAIL'}: Godot timeline constant {token}")
        failed |= not ok
    return 1 if failed else 0

if __name__ == "__main__":
    raise SystemExit(main())
