# Traditional 2D Anime Production — Sabnam

## Production decision
The final film will be made as a traditional 2D anime production: storyboard, model sheets, painted backgrounds, key poses, breakdowns, in-betweens, clean-up, colour, compositing, sound and final mastering. It will not be presented as finished merely because a browser canvas can export a five-minute file.

The current HybridWeb project is retained as a timing animatic and continuity preview only. Its cropped model-sheet artwork and procedural backgrounds are not final animation assets.

## Locked delivery
- Film: The Queen of Her Own Quiet Little World
- Runtime: exactly 300 seconds.
- Delivery: one continuous film, not 50 separate clips.
- Output: 1920 × 1080, 16:9, 60 fps, 18,000 output frames.
- Editorial structure: 50 internal six-second beats on one timeline.
- Character: Sabnam.
- Permanent costume: the exact white Bengali sari with red border and matching red blouse from the approved reference sheet in every scene. No costume changes.
- Permanent bangles on both wrists.
- Duty-only props: white nursing apron and small ladies' watch. These are removed/stowed after duty; they are not costume changes.
- Glasses are removed only for washing and sleep, then restored immediately.
- New Year jewellery and bindi are accessories only; they never replace or alter the sari/blouse.
- Setting: West Bengal winter, approximately 16°C in the evening/night. No snow, frost, heavy fog or visible breath clouds.
- Balcony sky and drawing: half-illuminated moon, never a full moon.

## Free production tools
| Task | Primary tool | Free alternative / supporting tool |
|---|---|---|
| Traditional 2D animation, X-sheet, levels, key poses and in-betweens | Tahoma2D | OpenToonz |
| Character drawing, clean-up and painted backgrounds | Krita | GIMP |
| Vector props, signs and crisp graphic elements | Inkscape | Krita |
| Optional local AI concept generation | ComfyUI with locally installed compatible open-weight models | Manual painting in Krita |
| 2D multiplane camera or optional 2.5D elements | Blender | Tahoma2D camera and compositing |
| Sound editing and mixing | Audacity | Tahoma2D audio track for sync checks |
| Final encoding and technical verification | FFmpeg / ffprobe | Tahoma2D image-sequence export |

All tools above are free to install and use. Local AI generation is optional and depends on the computer's hardware and model licence. It must not be a dependency for completing the film. Do not upload private character references to an external service without permission. Generated AI concepts must be manually checked and painted over; they are not automatically approved final assets.

## Production stages and approval gates

### 1. Reference and design lock
- Keep the supplied Sabnam model sheet as the identity source.
- Produce a clean turnaround: front, three-quarter, profile and rear.
- Produce expression, mouth, eye/blink, hand and full-body pose sheets.
- Match face shape, eye spacing, glasses, skin tone, hair silhouette, body proportions, bangles and the permanent sari.
- Do not invent a new face or costume for a new camera angle.
- Approval gate: compare every model sheet to the supplied reference before animation begins.

### 2. Environment and prop artwork
Paint reusable, layered 1920 × 1080 backgrounds for the hospital corridor/ward, staff room, West Bengal street at dusk, home approach, home interior, washbasin, kitchen/dining area, bedroom, mirror area and balcony.
- Separate foreground, midground and background for camera moves.
- Match the user's supplied environment references.
- Create reusable props: handbag, apron, watch, phone, meal and utensils, glasses, book, sofa, plants, lamp, sketchbook and pencil.
- Approval gate: review all locations at full resolution before scene animation.

### 3. Storyboard and animatic
- Preserve the complete story and its 50 internal beats.
- Draw shot thumbnails and specify shot size, screen direction, character action, prop contact, camera move and transition.
- Use the existing browser preview only to check timing and continuity.
- Approval gate: every beat must read clearly without relying on explanatory text.

### 4. Key animation
- Animate pose-to-pose: keys first, then breakdowns, then in-betweens.
- Use frame-by-frame replacement drawings for important expressions, hands, fabric contact and close-ups.
- Use restrained cut-out/rigged movement for reusable body parts only when it preserves anatomy and the hand-drawn look.
- Keep both bangles visible and attached to the wrists; props must be visibly grasped, placed and released.
- Secondary motion: hair, sari pallu, plants and lamp response to a gentle breeze.
- Quiet moments may hold drawings; movement and camera timing must still feel intentional.

### 5. Clean-up, ink and paint
- Clean all final linework in Krita or Tahoma2D.
- Use a fixed colour palette sampled from the approved character art.
- Preserve the same sari white, red border pattern and red blouse in all shots.
- Check hands, fingers, glasses, bangles, hair intersections and sari folds frame by frame on close-ups.
- No melting faces, changing eye spacing, floating jewellery, sliding props or flickering patterns.

### 6. Backgrounds, camera and compositing
- Paint background plates with foreground/midground/background layers.
- Use subtle parallax only when it improves depth; do not turn static art into a substitute for acting.
- Use motivated pans, slow push-ins, close inserts and clean cuts/dissolves.
- Hospital lighting is soft and practical; the winter street moves from warm dusk to cool evening; the balcony balances cool moonlight with a warm lamp.
- Keep the half moon consistent in every relevant shot.

### 7. Sound
Create an original score and sound design. Use Audacity for editing/mixing. Include restrained hospital ambience, footsteps, fabric and bangle sounds, utensils, water, pencil on paper, night breeze, distant city ambience, a soft email chime and distant fireworks. Use only original or properly licensed audio.

### 8. Mastering and quality control
- Assemble all scene image sequences in story order as one continuous 300-second master.
- Export 1920 × 1080 at 60 fps with synchronized audio.
- Verify duration, dimensions, frame rate, audio stream and successful playback with ffprobe and a full watch-through.
- The 60 fps delivery rate does not require 60 unique drawings for every second: held drawings are acceptable in quiet anime timing, while important motion and camera moves receive enough drawings to look smooth.
- Never label an animatic, still-image pan or placeholder export as the finished film.

## Repository layout
- Production/CharacterDesign/References/ — immutable user-supplied references.
- Production/Traditional2D/Character/ — approved model, expression, mouth, hand and pose sheets.
- Production/Traditional2D/Backgrounds/ — layered painted environment plates.
- Production/Traditional2D/Props/ — reusable prop artwork.
- Production/Traditional2D/Scenes/ — Tahoma2D/OpenToonz scene sources and shot notes.
- Production/Traditional2D/Audio/ — original score, ambience and mix sources.
- Production/Traditional2D/Exports/ — temporary image sequences and review renders; final master is a single file.
- Animation/HybridWeb/ — timing animatic only.

## Honest status
The repository currently contains references and a browser animatic. It does not yet contain the complete approved layered character pack, painted environment pack, traditional animation scene files or final sound mix. Those are the production work still required. The film is not finished until the final master passes the quality checks above.
