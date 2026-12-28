#!/usr/bin/env python3
"""Generate an original, gentle 210-second instrumental bed (no samples or borrowed melody).

The sound is intentionally simple and editable: soft decaying harmonic piano-like notes,
a quiet warm chord pad, and a restrained high-frequency shimmer. Requires numpy.
"""
from pathlib import Path
import argparse
import numpy as np
import wave

RATE = 48000
DURATION = 210.0
CHORDS = [
    [261.63, 329.63, 392.00, 493.88],  # Cmaj7
    [220.00, 261.63, 329.63, 392.00],  # Am7
    [174.61, 220.00, 261.63, 329.63],  # Fmaj7
    [196.00, 246.94, 293.66, 392.00],  # G6 colour
]
ARP = [0, 2, 1, 3, 2, 1, 0, 2]

def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", default="Audio/Masters/sabnam_original_score.wav")
    args = parser.parse_args()
    total = int(RATE * DURATION)
    mix = np.zeros(total, dtype=np.float64)
    # Slow, quiet sustained chord bed; change harmony every eight seconds.
    t = np.arange(total, dtype=np.float64) / RATE
    for bar, chord in enumerate(CHORDS * 7):
        start = bar * 8.0
        if start >= DURATION:
            break
        end = min(DURATION, start + 8.0)
        i0, i1 = int(start * RATE), int(end * RATE)
        local_t = t[i0:i1] - start
        fade_in = np.minimum(local_t / 1.6, 1.0)
        fade_out = np.minimum((end - start - local_t) / 1.8, 1.0)
        env = np.maximum(0.0, np.minimum(fade_in, fade_out))
        pad = np.zeros(i1 - i0)
        for j, hz in enumerate(chord):
            vibrato = 1.0 + 0.0012 * np.sin(2 * np.pi * 0.12 * local_t + j)
            pad += np.sin(2 * np.pi * hz * vibrato * local_t + j * 0.21) / (j + 1.4)
        mix[i0:i1] += 0.018 * env * pad

    # Sparse, soft piano-like arpeggio. Each note has a fast soft attack and long decay.
    note_len = 1.65
    step = 1.25
    event = 0
    while event * step < DURATION:
        start = event * step
        chord_index = min(3, int(start // 8.0) % 4)
        chord = CHORDS[chord_index]
        degree = ARP[event % len(ARP)]
        hz = chord[degree]
        # A gentle melodic contour enters the last 8 seconds, never a fanfare.
        if start >= 198.0:
            hz *= 2.0 if event % 3 == 0 else 1.0
        i0 = int(start * RATE)
        i1 = min(total, i0 + int(note_len * RATE))
        local = np.arange(i1 - i0, dtype=np.float64) / RATE
        attack = 1.0 - np.exp(-local * 24.0)
        decay = np.exp(-local * 2.35)
        env = attack * decay
        phase = event * 0.17
        tone = (
            np.sin(2 * np.pi * hz * local + phase)
            + 0.24 * np.sin(2 * np.pi * hz * 2.01 * local + phase * 0.7)
            + 0.08 * np.sin(2 * np.pi * hz * 3.98 * local)
        )
        mix[i0:i1] += 0.105 * env * tone
        event += 1

    # Soft stereo width and a very low, slowly moving air tone.
    left = mix.copy()
    right = mix.copy()
    shimmer = 0.0025 * np.sin(2 * np.pi * 523.25 * t) * (0.5 + 0.5 * np.sin(2 * np.pi * 0.035 * t))
    left += shimmer
    right += np.roll(shimmer, int(RATE * 0.012))
    # Slow fade-in/out; keep the ending graceful beneath the final title.
    fade = np.ones(total)
    fade[:int(2.5 * RATE)] = np.linspace(0, 1, int(2.5 * RATE))
    fade[-int(4.0 * RATE):] = np.linspace(1, 0, int(4.0 * RATE))
    stereo = np.column_stack((left * fade, right * fade))
    peak = float(np.max(np.abs(stereo)))
    if peak > 0:
        stereo *= min(1.0, 0.78 / peak)
    pcm = np.clip(stereo, -1.0, 1.0)
    pcm24 = (pcm * 8388607.0).astype(np.int32)
    # Pack signed 24-bit little-endian PCM.
    flat = pcm24.reshape(-1)
    packed = np.empty((flat.size, 3), dtype=np.uint8)
    packed[:, 0] = flat & 255
    packed[:, 1] = (flat >> 8) & 255
    packed[:, 2] = (flat >> 16) & 255
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    with wave.open(str(output), "wb") as wav:
        wav.setnchannels(2)
        wav.setsampwidth(3)
        wav.setframerate(RATE)
        wav.writeframes(packed.tobytes())
    print(f"Wrote original {DURATION:.1f}s 48 kHz / 24-bit stereo score: {output}")

if __name__ == "__main__":
    main()
