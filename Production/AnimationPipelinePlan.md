# Browser-Only Production Plan — One Continuous Five-Minute Film

## 1. Locked master specification

- Film: **The Queen of Her Own Quiet Little World**
- Lead: **Sabnam**
- Runtime: **300 seconds / 05:00**
- Frame rate target: **60 fps**
- Total frames: **18,000**, indexed 0–17,999
- Canvas: **1920 × 1080**, 16:9
- Structure: **one continuous narrative, one master timeline, one final video**
- Internal editorial structure: 50 six-second shot beats. These are camera/animation cues only—not separate scenes, clips or deliverables.
- Technology: HTML, CSS, vanilla JavaScript, Canvas 2D/SVG, Web Audio API and browser-native MediaRecorder.

## 2. Single source of truth

The canonical narrative and exact 50-beat time map live in `Production/Story/CompleteStoryTreatment.md`. The machine-readable lock is `Production/FilmSpecification.json`. Character identity and continuity are governed by `CharacterBible.md`, `CharacterConsistencyRules.md` and `CharacterOutfitSpecifications.md`.

If any older file says 3:30, 210 seconds, 12,600 frames, full moon, nine scenes, or separate clip exports, it is superseded by the five-minute single-film specification.

## 3. Retired production methods

Do not reintroduce Godot, Krita, Python rendering, Colab, FFmpeg, external AI-video services or server-side render workflows. The browser is the animation studio, playback runtime and recording environment.

## 4. Visual design and assets

### Sabnam master model
Create one reusable layered 2D model:
- face/head, ears, neck and stable skin shading;
- eyes, irises, pupils, eyelids, brows and mouth;
- front hair, crown, side locks and rear hair mass;
- rounded translucent glasses;
- torso, shoulders, upper/lower arms, hands and reusable hand poses;
- saree, blouse, apron, pallu and accessory layers;
- permanent bangles on both wrists.

Do not redraw or regenerate a new identity for every shot. All animation beats reuse the same approved model and stable facial geometry.

### Costume state machine
- Duty: white Bengali saree/red patterned border, matching red blouse, white apron, small ladies' watch, glasses, bangles; no bindi/earrings/necklace.
- Staff room: apron folded; watch placed into handbag; bangles remain.
- Home/rest: comfortable clothes; glasses except during face-washing and sleep; bangles remain; no balcony jewellery.
- Washing: glasses placed aside only for washing and restored immediately afterwards.
- Sleep: glasses safely beside bed; bangles remain.
- Awakening: she sits up and immediately puts glasses back on.
- All scenes: the same white Bengali saree with red patterned border and matching red blouse from the model sheet; no costume changes. New Year's jewellery/bindi are accessories only.
- Balcony through ending: this look remains unchanged.

### Environments and props
Build reusable layered 2D settings: hospital ward/corridor, staff room, West Bengal street/sunset, home, washbasin, kitchen/dining, bedroom, mirror/dressing area and balcony. Balcony props are sofa, plants, warm lamp, table, sketchbook, pencils, phone and *পথের পাঁচালী*.

### Animation and cinematography
Use pose-to-pose motion, natural blinks, breathing, eye direction, restrained expressions, readable hand/object contact, hair and saree-pallu secondary motion, page/pencil movement, gentle camera pushes/pans and subtle parallax. Maintain consistent screen direction and motivated cuts. No rubbery face morphs, floating props or random costume changes.

### Moon and weather
The balcony sequence is a clear West Bengal winter night around 16°C, with a gentle breeze. The moon is **half illuminated**, not full, in every balcony, sky, drawing and fireworks view. No snow, frost, rain, heavy fog or visible breath clouds.

## 5. Browser architecture

No build system or framework is required.

| File/module | Responsibility |
|---|---|
| `index.html` | Film stage, controls and internal timeline |
| `style.css` | Studio UI and responsive layout |
| `film.js` | Timeline, frame clock, renderer, playback and single master export |
| `character.js` | Reusable Sabnam model and pose transforms |
| `expressions.js` | Eyes, brows, mouth and expression transitions |
| `wardrobe.js` | Explicit costume/accessory states |
| `backgrounds.js` | Reusable environments and parallax layers |
| `props.js` | Phone, handbag, watch, apron, meal, book and balcony objects |
| `camera.js` | Framing, pans, push-ins and transitions |
| `audio.js` | Web Audio score, ambience and synchronized foley |
| `export.js` | One continuous browser recording |

All modules remain plain JavaScript. Canvas 2D is the primary compositor; SVG/DOM layers may be used for detailed linework, typography and reusable art.

## 6. Timeline and continuity

- Each internal beat is 360 frames.
- 50 beats = 18,000 frames = exactly five minutes.
- The master playhead is a global frame number, never a separate clip-local export clock.
- Clicking an internal beat seeks within the same master timeline.
- Playback starts from the current playhead; Restart returns to frame 0.
- Midnight occurs at 04:36 / frame 16,560. The phone changes to 12:00 AM, then the email notification follows immediately.
- Final title and quote resolve in the final six seconds.
- The export action records the complete 18,000-frame timeline into one file. No clip1…clip50 files are produced.

## 7. Browser audio

Use Web Audio API envelopes, oscillators, filters and gain nodes for an original subtle score prototype. Load only original or licensed local ambience/foley. The music palette is felt-piano-like notes, warm sustained textures and delicate strings. Add quiet hospital, footsteps, fabric, bangles, utensils, water, pencil, night breeze, city ambience, one soft two-note email chime and distant fireworks. No vocals, heavy drums, trailer hits or borrowed melodies.

Browser autoplay restrictions mean audio starts after the user presses Play or Export. For recording, connect the Web Audio destination to a MediaStream audio track and combine it with the canvas video track; verify the recorded audio is present and synchronized.

## 8. One master export

Use `HTMLCanvasElement.captureStream(60)` and `MediaRecorder` to record one continuous five-minute video. WebM is the dependable browser output. Use MP4 only when the active browser explicitly supports the requested MIME type. Never silently relabel a file.

Recording is real-time; keep the browser tab active and the device awake for five minutes. Browser load can affect actual cadence. Verify duration, resolution, frame rate, audio track and playback. Do not claim a verified 60 fps master without inspecting the actual recording.

## 9. Build and approval stages

1. **Timeline foundation:** prove one deterministic 18,000-frame playhead, seeking and complete playback.
2. **Character lock:** create Sabnam's reusable model from the reference and written identity specification; obtain approval.
3. **Wardrobe/props:** implement duty, home/rest and balcony states; check watch/apron, glasses and jewellery transitions.
4. **Environment art:** build reusable hospital, street, home, bedroom and balcony layers.
5. **Shot acting:** animate all 50 internal beats inside the same master timeline.
6. **Camera and compositing:** implement motivated cuts, camera movement, parallax and controlled lighting.
7. **Sound:** synchronize original score, ambience, foley and the exact email chime.
8. **Review/export:** watch the full film, check continuity and record one master video.

## 10. Canonical character and prop pool

The reusable library lives in `Production/AssetPool/asset-pool.json` and `ASSET_POOL.md`. The browser runtime loads `Animation/HybridWeb/asset-pool.js`, generated from the JSON source. Every scene resolves a canonical character, costume, environment, props and reference IDs from the pool. `scripts/validate-asset-pool.mjs` checks the registry and reference paths before rendering. Visual review status is preserved: a present file is not automatically an approved design.

## 11. GitHub Actions automation

The repository workflow at `.github/workflows/build-film.yml` runs the browser studio in Chromium, clicks the single-film export control, saves one browser-recorded master file, uploads it as the `sabnam-film` Actions artifact, and deploys a player page plus the latest video to GitHub Pages. The root README links to the player and workflow history. A first successful workflow run is required before automation is considered verified. The workflow does not create separate shot files.

The workflow currently automates the procedural animatic export; it does not upgrade placeholder artwork into finished anime art, add the planned soundtrack mix, or certify technical playback properties.

## 12. Acceptance checklist

- [ ] One continuous 05:00 master film.
- [ ] Exactly 18,000 frames at target 60 fps.
- [ ] 50 internal shot beats; no separate clip outputs.
- [ ] Same Sabnam face, glasses, hair and proportions.
- [ ] Both bangles visible throughout.
- [ ] Watch and apron removed/stowed correctly after duty.
- [ ] Glasses restored immediately after washing and after sitting up.
- [ ] Balcony jewellery introduced only during getting-ready.
- [ ] Half moon, mild 16°C West Bengal winter and correct balcony props.
- [ ] Exact midnight transition, email and fireworks.
- [ ] Final title and quote.
- [ ] One actual browser-recorded master file, with format and technical properties honestly verified.
