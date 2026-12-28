# Film Production Specification

## Locked technical specification

| Property | Locked value |
|---|---:|
| Working title | The Queen of Her Own Quiet Little World |
| Main character | Sabnam |
| Character ID | SABNAM |
| Runtime | 2 minutes 30 seconds (150 seconds) |
| Frame rate | 60 frames per second |
| Total frames | 9,000 |
| Resolution | 1920 × 1080 |
| Story structure | One continuous story; no nine-scene structure |
| Animation format | Editable, reusable 2D animation |
| Engine/tooling direction | Godot 4 / GDScript, Python automation and FFmpeg |

## Frame calculation

150 seconds × 60 frames per second = **9,000 frames**.

Use a continuous frame range of **0–8,999** (inclusive). The film is one continuous narrative, not nine scenes.

## Story and time of day

The story takes place in the **afternoon**. Do not depict late night, midnight, moonlight, or night-time lighting.

Sabnam finishes her nursing duty at the hospital. During duty, she wears her traditional white Bengali saree with a red patterned border and matching red blouse beneath her nurse apron. She wears **no earrings and no bindi during duty**.

After duty, she removes the apron and carries it separately. In the staff room, before leaving the hospital, she collects her thick cotton whitish-cream/off-white tote bag and puts on her personal earrings and small red bindi. Her saree remains on.

The narrative continues as one continuous story. Do not divide it into nine scenes or create a nine-scene breakdown. The precise events after the hospital departure remain open for creator direction.

The continuous story treatment is documented in [CompleteStoryTreatment.md](Story/CompleteStoryTreatment.md).

## Production requirements

- Build an editable, reusable 2D character animation project; not a slideshow or a one-shot AI video.
- Keep Sabnam's identity consistent with `Production/CharacterDesign/CharacterBible.md` and `CharacterConsistencyRules.md`.
- Preserve wardrobe continuity: the nurse apron is worn over the white-and-red Bengali saree.
- No earrings or bindi during duty; she puts them on in the staff room after duty.
- Maintain an afternoon setting throughout.
- Keep the entire story within the exact 150-second runtime at 60 FPS.
- Render the final master at 1920 × 1080 and 60 FPS.
- Any change to runtime, frame rate, resolution, or story structure must update this document and `FilmSpecification.json`.

## Continuity note

The previously described moonlight, midnight countdown, fireworks, and New Year 2027 ending have not been carried forward as confirmed events because they conflict with the corrected afternoon setting unless the creator specifies a daylight-appropriate context or a different story treatment.
