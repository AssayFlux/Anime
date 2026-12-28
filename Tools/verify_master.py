#!/usr/bin/env python3
"""Verify final MP4 technical delivery properties using ffprobe."""
import json
import subprocess
import sys

path = sys.argv[1] if len(sys.argv) > 1 else "Exports/Final/Sabnam_Master.mp4"
raw = subprocess.check_output([
    "ffprobe", "-v", "error", "-count_frames", "-show_streams",
    "-show_format", "-of", "json", path
], text=True)
data = json.loads(raw)
video = next((s for s in data["streams"] if s["codec_type"] == "video"), None)
audio = next((s for s in data["streams"] if s["codec_type"] == "audio"), None)
checks = {
    "1920x1080": video is not None and video.get("width") == 1920 and video.get("height") == 1080,
    "60 fps": video is not None and video.get("r_frame_rate") == "60/1",
    "12600 decoded frames": video is not None and int(video.get("nb_read_frames", -1)) == 12600,
    "210-second duration": abs(float(data["format"].get("duration", 0)) - 210.0) < 0.05,
    "stereo audio": audio is not None and int(audio.get("channels", 0)) == 2,
}
failed = False
for label, passed in checks.items():
    print(f"{'PASS' if passed else 'FAIL'}: {label}")
    failed |= not passed
raise SystemExit(1 if failed else 0)
