# Sabnam — Browser-Only Anime Production

**Film:** The Queen of Her Own Quiet Little World  
**Runtime:** 5:00 · 50 shots × 6 seconds · 18,000 frames at 60 fps  
**Canvas:** 1920 × 1080 · 16:9  
**Story dates:** 31 December 2026 → 1 January 2027  
**Only production technology:** HTML, CSS and vanilla JavaScript in a modern browser.

## The decision

This repository now uses one production path: a browser-based 2D animation studio. No Godot, Python, Colab, FFmpeg, external video-generation model, server-side renderer or AI-art workflow is part of the production pipeline. The film is authored, previewed, animated and recorded in the browser.

The story and approved character/wardrobe references remain the source of truth. The 50-shot order is not to be rewritten during technical refactoring.

## Story preserved

The 50 shots follow Sabnam from the end of her nursing shift, through the winter journey home, her quiet domestic evening and rest, waking and dressing for the balcony, reading and sketching beneath a half moon, the final seconds of 2026, midnight fireworks, the email from founder@assayflux.com, her smile and the closing title.

The complete shot list and scene labels live in `film.js`.

## Character and world continuity

- Sabnam is 24, Bengali, about 160 cm, fair with a warm light-brown undertone, soft oval face, rounded cheeks, large deep-brown eyes, rounded translucent glasses and long thick slightly wavy jet-black hair to mid-back.
- Both wrists always carry her beautiful bangles. Never remove them.
- Glasses are removed only for face-washing and sleep. She puts them back on immediately after washing and immediately after sitting up.
- Duty: white Bengali saree with elegant red patterned border, matching red blouse, white nursing apron, small ladies' watch. No earrings, necklace or bindi.
- Staff room: she folds the apron and puts the watch in her handbag. Bangles remain.
- Home: modest comfortable clothes; bangles remain; no extra jewellery.
- Balcony: light-maroon silk saree with intricate traditional design and a distinct matching blouse, jhumka earrings, delicate chain with small heart locket, small red bindi, glasses and bangles.
- West Bengal winter: approximately 16°C, clear crisp air and gentle breeze. No snow, frost, rain, heavy fog or visible breath clouds.
- The balcony moon is half illuminated, never full.
- Balcony set: small comfortable sofa, plants, warm decorative lamp, side table, sketchbook, pencils, phone and Bengali book *পথের পাঁচালী*.
- Midnight email: sender `founder@assayflux.com`; subject `Happy New Year, Sabnam!`; exact body: “Sabnam, Happy New Year! May this year bring you happiness, courage, and beautiful growth. Wishing you a wonderful year ahead.”
- End cards: `THE QUEEN OF HER OWN QUIET LITTLE WORLD`, `HAPPY NEW YEAR 2027`, and “Some people don't need to conquer the world to be extraordinary. They only need to make their little corner of it beautiful.”

## Visual design system

The target is a premium, hand-crafted 2D anime look—not a flat slideshow and not a collection of unrelated generated clips.

1. **Character model:** create one reusable Sabnam model sheet and a layered character rig. Keep head/face, eyes, eyelids, brows, mouth, glasses, front/back hair, torso, upper/lower arms, hands, saree, blouse, apron and jewellery as independently controllable layers. The face proportions and hair silhouette are locked.
2. **Wardrobe variants:** duty, home/rest and balcony are separate controlled costume states. The watch and apron exist only during duty; balcony jewellery appears only in the getting-ready sequence. Bangles are permanent.
3. **Expression library:** neutral, attentive, caring smile, tired-but-peaceful, sleepy, awakening, focused sketching, quiet wonder and warm New Year smile. Use restrained transitions, eye darts and natural blinking.
4. **Environment library:** hospital corridor/ward, staff room, winter street and sunset, home interior, washbasin, kitchen/dining area, bedroom, mirror/dressing area and balcony/night sky. Build backgrounds from layered illustrated planes for subtle parallax.
5. **Props:** handbag, apron, ladies' watch, phone/email screen, meal and utensils, glasses, Bengali book, sofa, plants, lamp, sketchbook, pencil and half-moon drawing. Reuse the same prop design wherever it reappears.
6. **Motion:** pose-to-pose animation with easing, subtle breathing, blinking, eye movement, hair sway, saree-pallu movement, bangle glints, hand contact and carefully timed gestures. Avoid random motion and exaggerated acting.
7. **Camera and light:** slow pans, gentle push-ins, composed wide shots and intimate close-ups. Warm hospital/home practical light contrasts with cool winter dusk and moonlight; the balcony lamp provides a warm foreground pool.
8. **Compositing:** depth layers, restrained bloom, soft shadows, subtle grain and controlled fireworks particles. Keep the half moon geometrically consistent across the sky and sketch shots.

## Browser implementation

- `index.html`: the studio interface, preview stage, shot browser, playback controls and export controls.
- `style.css`: responsive production UI and stage presentation.
- `film.js`: canonical 50-shot timeline, scene state, drawing/compositing, playback and browser recording.
- Future vanilla-JS modules should be split by responsibility: `timeline.js`, `character.js`, `expressions.js`, `wardrobe.js`, `backgrounds.js`, `props.js`, `camera.js`, `audio.js` and `export.js`. No framework or build step is required.
- Use a deterministic frame clock: frame number, not wall-clock time, drives animation. Every shot is 360 frames; the complete film is 18,000 frames.
- Use Canvas 2D for compositing and drawing, with SVG/HTML layers where crisp reusable artwork is more appropriate. CSS handles the studio interface and optional DOM-based effects.
- Use the Web Audio API for original, subtle piano-like tones, warm pads and environmental/foley cues. Audio must be generated or recorded as original/licensed material; no borrowed melodies.
- Browser recording uses `canvas.captureStream(60)` and `MediaRecorder`. WebM is the dependable browser output. MP4 is offered only if the current browser explicitly supports an MP4 MediaRecorder MIME type; never silently label WebM as MP4.

## Export workflow

1. Open `Animation/HybridWeb/index.html` in a modern desktop browser (a local static server is recommended).
2. Preview all 50 shots and approve the continuity and timing.
3. Export each six-second shot as `clip1.webm` … `clip50.webm`. Keep the browser tab active during real-time recording.
4. Review clips, then use the browser's native download interface to save them.
5. The final assembly/export feature must remain in JavaScript and browser APIs. Do not introduce a Python, Colab, FFmpeg or external encoder dependency. Where the browser cannot produce a requested container/codec, state that limitation instead of pretending it can.

## Quality status

The current canvas is an early procedural animatic: its geometric character and backgrounds are placeholders, not finished anime artwork. The 50-shot story timeline exists, but the final layered character model, painted environments, expressive animation and complete sound design still need to be built. Do not call the film finished until those assets are implemented and every exported clip has been reviewed.

## Production rule

**Continuity before quantity.** Every shot must reuse the same Sabnam model, scene assets, palette and costume state. A beautiful isolated shot that changes her face, glasses, hair, bangles or outfit is a failed shot.
