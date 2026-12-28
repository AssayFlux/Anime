# Original Sound and Music Cue Sheet

**Mood:** subtle, sweet, intimate and quietly hopeful.  
**Film runtime:** 05:00, one continuous master timeline.  
**Implementation:** Web Audio API plus original/licensed local audio assets.  
**Mix:** restrained stereo playback; no harsh peaks.

## Sound palette

- Soft felt-piano-like motif and warm sustained texture.
- Occasional delicate string-like shimmer.
- Quiet hospital room tone and distant corridor movement.
- Footsteps, saree/apron fabric, bangles, handbag and watch handling.
- West Bengal winter evening air, distant birds and neighborhood ambience.
- Home door, kitchen utensils, water, plate and quiet dining room.
- Soft bedding, gentle sleep music and night ambience.
- Pencil on paper, book pages and phone handling.
- One original delicate two-note email chime.
- Distant, soft fireworks—never harsh explosions.

No vocals, heavy drums, trailer hits or borrowed/copyrighted melodies. Music remains below meaningful foley.

## Five-minute cue map

| Film time | Story / sound |
|---|---|
| 00:00–00:30 | Hospital afternoon: restrained motif, room tone, corridor activity and careful nursing-work details. |
| 00:30–01:00 | Staff room and departure: apron fold, watch placed in handbag, bangles, footsteps and exit ambience. |
| 01:00–01:36 | Sunset walk: warm piano phrase, breeze, birds, phone camera shutter and neighborhood ambience. |
| 01:36–02:30 | Home routine and meal: door, belongings, face washing, utensils, steam/meal atmosphere and peaceful dinner. |
| 02:30–03:00 | Bedroom and sleep: table tidying, glasses placed beside bed, soft headphones music and gentle fade into night. |
| 03:00–03:36 | Awakening and getting ready: moonlit room, glasses restored immediately, hair, saree fabric and delicate jewellery sounds. |
| 03:36–04:24 | Balcony and moon drawing: door, night breeze, leaves, book pages, pencil strokes and warm lamp ambience. |
| 04:24–04:30 | Phone shows 11:59 PM, 31 December 2026; music becomes intimate and expectant. |
| 04:30–04:36 | Final seconds: 11:59:57, :58, :59; gently suspend the harmony. |
| 04:36–04:42 | 12:00 AM, 1 January 2027; fireworks begin and the email notification arrives immediately with one soft two-note chime. |
| 04:42–04:48 | Hold on the incoming-email notification from founder@assayflux.com; Sabnam opens it. Do not play a second chime. |
| 04:48–04:54 | Sabnam reads the message; lower the music slightly, then let a tender motif bloom with her smile. |
| 04:54–05:00 | Fireworks shimmer in her glasses; title, New Year greeting and final line resolve into a gentle fade. |

## Exact midnight email

Immediately after the display changes to **12:00 AM — 1 January 2027**, show one incoming email and play one short, soft two-note chime.

**From:** founder@assayflux.com  
**Subject:** Happy New Year, Sabnam!

> Sabnam, Happy New Year! May this year bring you happiness, courage, and beautiful growth. Wishing you a wonderful year ahead.

The sender, subject and body must match exactly. Do not add a second notification or spoken voiceover.

## Browser audio notes

Use gain envelopes to avoid clicks. Keep ambience low and continuous across cuts where appropriate. Cue start times are tied to the master frame clock. Browser autoplay restrictions mean sound begins after a user gesture.

For the single master recording, connect the Web Audio output to a MediaStream audio track and combine it with the canvas capture video track. Verify that the exported master actually contains synchronized audio; do not describe a silent recording as the final soundtrack mix.
