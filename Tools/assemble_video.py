#!/usr/bin/env python3
"""Assemble the numbered 60 FPS frame sequence and original stereo score with FFmpeg."""
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]
frames = ROOT / "frames"
audio = ROOT / "Audio" / "Masters" / "sabnam_original_score.wav"
output = ROOT / "Exports" / "Final" / "Sabnam_Master.mp4"
output.parent.mkdir(parents=True, exist_ok=True)
cmd = [
    "ffmpeg", "-y", "-framerate", "60", "-start_number", "0",
    "-i", str(frames / "%06d.png"), "-i", str(audio),
    "-map", "0:v:0", "-map", "1:a:0", "-frames:v", "12600",
    "-c:v", "libx264", "-preset", "medium", "-crf", "17",
    "-pix_fmt", "yuv420p", "-r", "60",
    "-c:a", "aac", "-b:a", "256k", "-ar", "48000",
    "-t", "210", "-movflags", "+faststart", str(output)
]
subprocess.run(cmd, check=True)
print(f"Created {output}")
