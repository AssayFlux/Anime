# Film Production Specification

## Current locked technical specification

| Property | Locked value |
|---|---:|
| Working title | The Queen of Her Own Quiet Little World |
| Main character | Sabnam |
| Character ID | SABNAM |
| Runtime | 2 minutes 30 seconds (150 seconds) |
| Frame rate | 60 frames per second |
| Total frames | 9,000 |
| Resolution | 1920 × 1080 |
| Scene count | 9 |
| Animation format | Editable, reusable 2D animation |
| Engine/tooling direction | Godot 4 / GDScript, Python automation and FFmpeg |

## Frame calculation

150 seconds × 60 frames per second = **9,000 frames**.

Use a continuous frame range of **0–8,999** (inclusive). Scene frame ranges must be contiguous, non-overlapping and add up to exactly 9,000 frames. Do not reuse the superseded 120-second / 24-FPS / 2,880-frame target.

## Story overview

On December 31, 2026, Sabnam finishes her nursing shift and returns home. She rests, wakes to the moonlight, and spends a quiet, creative moment drawing on her balcony. As the New Year arrives, the countdown and fireworks bring a gentle celebration to her peaceful private world.

In the hospital opening, Sabnam wears her traditional white Bengali saree with a red patterned border and matching red blouse **under her nurse apron**. She removes the apron and carries it in one hand; the saree remains on. She then enters the staff room to collect her thick cotton whitish-cream/off-white tote bag.

The full nine-scene story treatment, including confirmed beats and details still awaiting approval, is documented in [CompleteStoryTreatment.md](Story/CompleteStoryTreatment.md).

The closing title is:

**THE QUEEN OF HER OWN QUIET LITTLE WORLD**  
**HAPPY NEW YEAR 2027**

## Production requirements

- Build an editable, reusable 2D character animation project; not a slideshow or a one-shot AI video.
- Keep Sabnam's identity consistent with `Production/CharacterDesign/CharacterBible.md` and `CharacterConsistencyRules.md`.
- Preserve wardrobe continuity: the nurse apron is worn over the white-and-red Bengali saree in the hospital opening.
- Design all nine scene durations and frame ranges to fit the exact 150-second runtime at 60 FPS.
- Keep animation timing, audio timing, transitions and final title within the 9,000-frame master timeline.
- Render the final master at 1920 × 1080 and 60 FPS.
- Any change to runtime, frame rate, resolution or scene count must update this document and the machine-readable `FilmSpecification.json`.

## Superseded specification

The earlier target of 120 seconds, 24 FPS and 2,880 frames is obsolete. The current authoritative target is 150 seconds, 60 FPS and 9,000 frames.
