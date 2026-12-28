# Original Sound and Music Cue Sheet

**Mood:** subtle, sweet, intimate and quietly hopeful.  
**Runtime:** 05:00.  
**Browser implementation:** Web Audio API plus original/licensed local audio assets.  
**Mix target:** clear, restrained stereo playback; no harsh peaks.

## Sound palette

- A soft felt-piano-like motif, represented initially with gentle Web Audio tones.
- Warm sustained pads and occasional delicate string-like texture.
- Quiet hospital room tone, corridor movement and distant footsteps.
- Saree/apron fabric, bangles, handbag and watch handling.
- Winter evening air, distant birds and soft neighborhood ambience.
- Home door, kitchen utensils, water, plate and quiet dining room.
- Soft bedding, room tone and night ambience.
- Pencil on paper, book pages, phone handling and a single delicate email chime.
- Distant, soft fireworks—never harsh explosions.

No vocals, heavy drums, trailer hits or borrowed/copyrighted melodies. Music must remain below meaningful foley.

## Five-minute cue map

| Film time | Story / sound |
|---|---|
| 00:00–00:30 | Hospital afternoon: restrained motif, room tone, distant corridor activity and gentle nursing-work details. |
| 00:30–01:06 | Staff room and winter exit: apron fold, watch placed in handbag, bangles, footsteps and dusk ambience. |
| 01:06–01:42 | Sunset journey and arrival home: warm piano phrase, breeze, distant neighborhood ambience, door and handbag. |
| 01:42–02:30 | Home routine and meal: quiet washing, kitchen utensils, steam/meal atmosphere and peaceful dinner. |
| 02:30–03:06 | Bedroom rest and awakening: music thins, soft room tone, glasses placed beside bed and put back on after sitting up. |
| 03:06–03:42 | Getting ready: fabric movement, hair and jewellery details; main motif returns with warmth. |
| 03:42–04:24 | Balcony and moon drawing: gentle night breeze, distant city ambience, book pages and pencil strokes. |
| 04:24–04:42 | 11:59 PM and final countdown: keep the music intimate; create anticipation without a dramatic rise. |
| 04:42–05:00 | Midnight, fireworks and email: subtle harmonic lift, one original two-note notification, brief music dip while she reads, then a tender resolution under the final title and quote. |

## Midnight email continuity

Immediately after the display changes to **12:00 AM — 1 January 2027**, show the new email from **founder@assayflux.com** and play one short, soft two-note chime.

**Subject:** Happy New Year, Sabnam!

> Sabnam, Happy New Year! May this year bring you happiness, courage, and beautiful growth. Wishing you a wonderful year ahead.

The sender, subject and body must match exactly. Do not add a second notification or spoken voiceover.

## Web Audio implementation notes

Use gain envelopes to avoid clicks. Keep ambience low and continuous across cuts where appropriate. Use deterministic cue start frames so playback and clip export stay synchronized. Browser autoplay policies require audio to begin only after a user gesture such as pressing Play. If a browser cannot record the audio mix into the canvas capture stream, combine the audio and video tracks with browser MediaStream APIs and verify the resulting file before export.
