# Sabnam — Browser-Only Continuous Anime Film

**Film:** The Queen of Her Own Quiet Little World  
**Runtime:** 05:00 exactly · 300 seconds · 18,000 frames at target 60 fps  
**Canvas:** 1920 × 1080 · 16:9  
**Story dates:** 31 December 2026 → 1 January 2027  
**Production technology:** HTML, CSS, vanilla JavaScript and browser-native APIs only.

## One film, not 50 clips

The deliverable is **one continuous five-minute video**. The 50 six-second entries in `film.js` are internal shot beats used to organize staging, camera framing, animation and continuity review. They are not separate scenes, clips, files or exports. The studio provides one playback timeline and one `Export one complete film` action.

The story and character bible remain authoritative. The 50-beat order is an editorial aid inside one uninterrupted master timeline.

## Canonical story

Sabnam finishes her nursing shift, folds her apron and puts her small watch in her handbag. She walks through the mild West Bengal winter sunset, photographs the sky and returns home. She keeps wearing the same white Bengali saree with red patterned border and matching red blouse at home, while washing, eating, resting and sleeping. After waking, she immediately puts her glasses back on and arranges her hair. She may add jhumkas, a heart-locket chain and a small red bindi for the balcony; these are accessories only and she never changes clothes. Both bangles remain on her wrists throughout. She settles in her balcony among plants, lamp, sofa, sketchbook, pencils and *পথের পাঁচালী*, sketches the **half-illuminated moon**, and watches the final seconds of 2026. At midnight she receives the exact email from `founder@assayflux.com`, reads it, smiles and watches soft fireworks. The title and final reflective line close the same film.

## Continuity canon

- Sabnam is 24, Bengali, about 160 cm, fair with warm light-brown undertone, soft oval face, rounded cheeks, deep-brown eyes, rounded transparent glasses and long thick slightly wavy jet-black hair to mid-back.
- Beautiful bangles on both wrists in every part of the film; never remove them.
- Glasses are removed only for face-washing and sleep. Put them back immediately after washing and immediately after sitting up after sleep.
- Duty: white Bengali saree with red patterned border, matching red blouse, white nursing apron, small ladies' watch and glasses. No earrings, necklace or bindi.
- Staff room: fold apron; remove watch and put it in handbag. Bangles remain.
- Home/rest: modest comfortable clothes, no bindi, earrings or necklace.
- Balcony: the same white-and-red saree and matching red blouse, with optional New Year's accessories; no costume change.
- West Bengal winter around 16°C; clear crisp air, gentle breeze; no snow, frost, rain, heavy fog or visible breath clouds.
- Balcony sky and drawing show a half-illuminated moon, never a full moon.
- Midnight email sender: `founder@assayflux.com`; subject: `Happy New Year, Sabnam!`; body: “Sabnam, Happy New Year! May this year bring you happiness, courage, and beautiful growth. Wishing you a wonderful year ahead.”

## Visual design

The target is a premium, hand-crafted 2D anime look—not a slideshow and not unrelated generated shots.

1. **One reusable Sabnam model:** layered face, eyes, eyelids, brows, mouth, glasses, hair, torso, arms, hands, costume and jewellery. Face geometry, eye spacing, hair silhouette, skin tone and proportions are locked.
2. **One permanent costume:** the white saree with red patterned border and matching red blouse remain unchanged for the entire film. Watch/apron are duty-only; New Year's jewellery is accessory-only. Bangles are permanent.
3. **Expression library:** attentive, caring smile, tired-but-peaceful, sleepy, awakening, focused sketching, quiet wonder and warm New Year smile.
4. **Environment library:** hospital, staff room, winter street/sunset, home, washbasin, kitchen/dining, bedroom, dressing mirror and balcony.
5. **Reusable props:** handbag, apron, watch, phone/email UI, meal/utensils, glasses, Bengali book, sofa, plants, lamp, sketchbook and pencil.
6. **Motion:** natural blinking, breathing, eye movement, head turns, careful hand contact, page/pencil action, hair/pallu sway and subtle bangle glints.
7. **Camera and light:** composed wides, medium action shots, close inserts, slow pans and gentle push-ins. Warm practical light contrasts with cool dusk/moonlight. The half moon stays consistent.
8. **Compositing:** layered backgrounds, restrained parallax, soft shadows, subtle bloom and controlled distant fireworks.

## Browser project

- `index.html`: one-film studio UI, preview canvas and timeline controls.
- `style.css`: responsive studio presentation.
- `film.js`: canonical internal shot timeline, deterministic frame clock, drawing/compositing, continuous playback and one-master recording.
- Future plain-JavaScript modules may separate `character.js`, `expressions.js`, `wardrobe.js`, `backgrounds.js`, `props.js`, `camera.js`, `audio.js` and `export.js`. No framework or build step is required.
- Canvas 2D is the main compositor; SVG/DOM layers may be used for crisp reusable art. CSS styles the studio and optional DOM effects.
- Web Audio API is the browser sound layer; audio begins only after a user gesture.

## Deterministic single timeline

- 50 internal beats × 360 frames = 18,000 frames.
- The master timeline starts at frame 0 and ends at frame 17,999.
- Midnight transition: film time 04:36, frame 15,960.
- Selecting a shot seeks the playhead within the same master film.
- Playback and export never create a per-shot video file.

## One-file export

Use `canvas.captureStream(60)` and browser-native `MediaRecorder` to record the complete five-minute timeline as one continuous video. WebM is the dependable browser output. MP4 is selected only if the active browser explicitly supports the requested MP4 MIME type. Never relabel WebM as MP4.

Recording is real-time: keep the tab active and the computer awake for the full five minutes. Browser load can affect capture cadence, so inspect the resulting file's duration, dimensions, frame rate and playback before calling it final. The current export captures the canvas video track only. The Web Audio soundtrack plan is documented but is not yet mixed into the recorded MediaStream. The current geometric canvas artwork is an animatic placeholder, not the final anime film. The repository workflow automates this same single-file browser export and publishes a player after a successful run.

## Quality status

The current canvas is still an early procedural animatic, not finished feature-quality anime artwork. Its geometric character and simplified backgrounds are placeholders. The detailed approved character model, painted environments, shot-specific acting, full audio mix and verified final master still need to be implemented. Never call the film finished until those stages are complete.

**Production rule: one story, one Sabnam model, one continuous five-minute timeline, one final video.**
