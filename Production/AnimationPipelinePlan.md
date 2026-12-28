# Browser-Only HTML, CSS and JavaScript Animation Plan

## 1. Locked film specification

- **Film:** The Queen of Her Own Quiet Little World
- **Lead:** Sabnam
- **Runtime:** 5 minutes (300 seconds)
- **Shot structure:** 50 shots × 6 seconds
- **Frame rate target:** 60 fps
- **Total frame target:** 18,000 frames
- **Canvas target:** 1920 × 1080, 16:9
- **Setting:** West Bengal, India; 31 December 2026 to 1 January 2027
- **Production stack:** HTML, CSS, vanilla JavaScript and browser-native APIs only.

The canonical story, character bible, proportions, palette, wardrobe specifications and reference image remain authoritative. The technical implementation must not rewrite story beats.

## 2. Retired approaches

The production no longer uses Godot, Krita, Python scripts, Colab notebooks, FFmpeg, hosted render workflows, external AI video services or a server-side render pipeline. These are not required dependencies and must not be reintroduced. The browser is the studio, animation runtime and recording environment.

## 3. Visual design and asset construction

### 3.1 Sabnam model

Create a single approved reusable model with stable face geometry and layered parts:
- head and face silhouette, ears, neck and skin shading;
- eye whites, irises, pupils, eyelids, brows and mouth;
- front hair, crown, side locks and rear hair mass;
- translucent glasses with fixed frame geometry;
- torso, shoulders, upper/lower arms, hands and fingers;
- saree body, pleats, border, blouse, pallu and apron as costume-specific layers;
- permanent bangles on both wrists.

The face, eye spacing, glasses scale, hairline, hairstyle, skin tone and body proportions must never drift between shots. Build a small set of reusable hand poses for phone, book, pencil, utensils, apron and handbag contact.

### 3.2 Costume state machine

Use explicit scene states rather than guessing wardrobe from background colour.

| State | Costume and accessories |
|---|---|
| Duty | White saree with red patterned border, matching red blouse, white nursing apron, small ladies' watch, glasses and bangles |
| Staff room / leaving | Apron folded; watch placed in handbag; duty saree remains until she changes at home; bangles remain |
| Home | Modest comfortable clothes, glasses except during washing/sleep, bangles; no added jewellery |
| Washing | Glasses placed safely aside only for face-washing; bangles remain |
| Rest / sleep | Home clothes; glasses placed safely beside bed; bangles remain |
| Awakening | She sits up and immediately puts glasses on |
| Getting ready | Light-maroon silk saree, distinct matching blouse, jhumkas, thin chain with small heart locket, small red bindi, glasses and bangles |
| Balcony | The complete balcony look remains unchanged through the moon, drawing, countdown, email and fireworks shots |

The small ladies' watch is a duty prop only. Jhumkas, heart locket and bindi appear only during the dedicated balcony preparation passage. Bangles are present in every scene.

### 3.3 Environments and props

Build reusable, layered 2D environments for the hospital ward/corridor, staff room, West Bengal street at sunset, home interior, washbasin, kitchen, dining area, bedroom, dressing mirror and balcony. The balcony contains the small sofa, plants, warm lamp, side table, sketchbook, pencils, phone and Bengali book *পথের পাঁচালী*.

Use foreground, midground and background layers. Move them at different camera rates for subtle parallax. Reuse the same prop drawings and proportions whenever an item returns.

### 3.4 Acting and animation

Use pose-to-pose animation with deterministic interpolation:
- breathing and subtle shoulder movement;
- natural blink cycles and small eye-direction changes;
- gentle head turns and restrained facial expression changes;
- hand-to-object contact with readable finger poses;
- hair and saree-pallu movement driven by a soft breeze;
- subtle bangle highlights and cloth folds;
- careful page turns, pencil strokes, phone interaction and email reading;
- restrained smile progression and fireworks reflections in the glasses.

No rubbery face morphing, uncontrolled particle clutter, random blinking, floating props or sudden costume changes. Use easing curves and hold key poses long enough for the audience to read the emotion.

### 3.5 Cinematography and colour

Use composed wides to establish location, medium shots for actions and close-ups for hands, eyes, bangles, watch, pencil and email. Prefer slow pans and gentle push-ins over constant camera movement. The hospital and home use soft warm practical light; the evening street transitions through sunset amber into cool blue; the balcony uses moonlit cool tones with a warm lamp in the foreground. The moon is a true half-illuminated moon in every relevant shot.

Weather remains a clear, mild West Bengal winter night around 16°C: gentle breeze only, no snow, frost, rain, heavy fog or visible breath clouds.

## 4. Browser architecture

Use a no-build, no-framework web app.

| File/module | Responsibility |
|---|---|
| `index.html` | Stage, controls, timeline, shot selector and status |
| `style.css` | Studio UI, responsive layout and presentation |
| `film.js` | Current entry point; timeline and renderer integration |
| `timeline.js` | 50 shot definitions, frame ranges and scene transitions |
| `character.js` | Stable Sabnam model, layered rig and pose transforms |
| `expressions.js` | Reusable eyes, brows, mouth and expression transitions |
| `wardrobe.js` | Explicit costume/accessory state and continuity checks |
| `backgrounds.js` | Reusable environment layers and palette |
| `props.js` | Handbag, apron, watch, glasses, food, phone, books, plants and balcony objects |
| `camera.js` | Shot framing, pans, push-ins and parallax |
| `audio.js` | Web Audio API score, ambience and synchronized foley |
| `export.js` | Clip recording, file naming and export capability checks |

These modules are plain JavaScript files loaded by the page. Keep source artwork in browser-friendly SVG/PNG assets when required; the runtime, scene logic and rendering orchestration remain HTML/CSS/JS. Canvas 2D is the primary compositor; SVG and DOM layers may be used where they improve crisp linework or text.

### Deterministic timeline

- Each shot is exactly 360 frames.
- Shot 1 starts at frame 0; shot 50 ends at frame 17,999.
- Use integer frame numbers as the source of truth. Do not let accumulated timer drift decide shot boundaries.
- At 60 fps, one frame is 1/60 second; each six-second shot has exactly 360 frames.
- Every render/preview call should be reproducible from the same shot ID and frame number.

## 5. Sound design in the browser

Use Web Audio API oscillators, envelopes, filters and gain nodes for an original subtle score prototype. Original recorded/licensed sound files may be loaded as local assets. No Python score generator, external DAW pipeline or FFmpeg mixing stage is part of the browser-only workflow.

Sound palette: soft piano-like motif, warm sustained texture, delicate strings/pad, quiet hospital ambience, footsteps, fabric, bangles, utensils, water, pencil on paper, winter air, distant city ambience, one gentle two-note email chime and distant soft fireworks. No vocals, heavy drums, trailer hits or borrowed melodies. Keep the music below important foley.

The email appears immediately after the midnight transition:
- From: `founder@assayflux.com`
- Subject: `Happy New Year, Sabnam!`
- Body: “Sabnam, Happy New Year! May this year bring you happiness, courage, and beautiful growth. Wishing you a wonderful year ahead.”

## 6. Browser export and format honesty

Use `HTMLCanvasElement.captureStream(60)` with `MediaRecorder` where supported. Check `MediaRecorder.isTypeSupported()` before choosing a MIME type. WebM is the dependable browser recording target. Some browsers/platforms may support MP4 recording, but this is not universal.

Do not claim that JavaScript can always encode H.264 MP4 natively. If the browser only supports WebM, label the file WebM. The export UI must show the actual MIME type, frame-rate request and recording status. Keep the browser tab active during real-time recording; MediaRecorder capture may not sustain real-time 60 fps on every device. Verify the actual output before describing it as 60 fps.

Export each clip with deterministic names `clip1` through `clip50`. A future all-clips export should respect browser download limits and allow sequential per-clip export. Never claim the full film was rendered until all 50 clips are saved and verified.

## 7. Implementation stages

1. **Browser foundation:** correct five-minute timeline, preview stage, frame clock, scene selection and responsive controls.
2. **Model lock:** create the detailed reusable Sabnam model, reference proportions, facial features, glasses and hair. Approve before building all scenes.
3. **Wardrobe and prop lock:** implement costume states, permanent bangles, duty watch/apron transitions and balcony accessories.
4. **Environment art:** create the reusable hospital, street, home, bedroom and balcony layers with the established palette and lighting.
5. **Shot-specific acting:** animate the exact 50 story beats with gestures, expressions, object interaction, camera framing and transitions.
6. **Sound:** add subtle original score, ambience, foley and the exact midnight notification using browser audio APIs.
7. **Review and export:** review every shot for identity, wardrobe, moon phase, time continuity, readable email and title cards; export and inspect each clip.

## 8. Acceptance checklist

- [ ] Exactly 50 shots, 6 seconds each, 300 seconds total.
- [ ] 18,000-frame timeline at target 60 fps.
- [ ] Same Sabnam face, proportions, glasses and hair in every shot.
- [ ] Bangles visible on both wrists in all 50 shots.
- [ ] Watch and apron only during duty; watch goes into handbag in staff room.
- [ ] Glasses removed only for washing and sleep; restored immediately afterwards.
- [ ] Balcony outfit and jewellery appear only in the getting-ready passage.
- [ ] Clear West Bengal winter around 16°C; no snow/frost/rain/heavy fog.
- [ ] Half moon, not full moon, in balcony sky and drawing.
- [ ] Exact midnight date transition, fireworks, email sender/subject/body and final title.
- [ ] Sound remains subtle and original.
- [ ] Exported files use honest, browser-supported format labels and are reviewed individually.

## 9. Delivery

The deliverable is the browser-based production studio and its 50 reviewed clip files. Keep the source story, character reference and design documents in the repository. The project is not complete merely because the timeline plays: final model artwork, environments, acting, sound and verified exports must all be present.
