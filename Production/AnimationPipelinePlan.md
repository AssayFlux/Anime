# Sabnam — Traditional 2D Production Pipeline

## 1. Film lock
- Title: The Queen of Her Own Quiet Little World
- Character: Sabnam
- Runtime: 05:00 exactly (300 seconds)
- Output: 1920 × 1080, 16:9, 60 fps, 18,000 frames
- One continuous master film; 50 internal six-second beats are shot-planning units, never separate deliverables.
- Production style: traditional 2D anime with storyboard, model sheets, painted backgrounds, keys, breakdowns, in-betweens, clean-up, colour, compositing and sound.

## 2. Permanent character and wardrobe continuity
Sabnam wears the same white Bengali sari with red border and matching red blouse from the approved model sheet in every scene. There are no outfit changes, including at home, while resting, or on the balcony. The sari and blouse must be recognisable and consistent in every shot.
- Both bangles remain on both wrists throughout.
- White nursing apron and small ladies' watch are duty-only props. She folds/stows the apron and puts the watch in her handbag after the shift.
- Glasses are removed only for face-washing and sleep. She puts them back immediately after washing and immediately after sitting up after sleep.
- New Year earrings, heart-locket chain and small red bindi are accessories only. They do not change the sari or blouse.
- Keep the West Bengal winter evening/night around 16°C, clear and gently breezy.
- The moon is half illuminated in all relevant balcony, sky, drawing and fireworks shots.
Any older costume-change instruction in historical notes is superseded by this section and the current CharacterOutfitSpecifications document.

## 3. Free toolchain
- Tahoma2D: primary traditional 2D animation, X-sheet, drawing levels, keys, breakdowns, in-betweens and compositing.
- OpenToonz: compatible free alternative if Tahoma2D is unavailable.
- Krita: model sheets, character clean-up, frame painting and background painting.
- GIMP: raster corrections, masks and texture work.
- Inkscape: vector props, signs and graphic overlays.
- ComfyUI with locally installed models: optional concept-art assistant only; local hardware required. All generated designs need manual clean-up and approval.
- Blender Grease Pencil: optional multiplane/2.5D camera work, not a replacement for hand-drawn acting.
- Audacity: sound editing and mix.
- FFmpeg/ffprobe: final assembly and technical verification.
No paid cloud generation, paid AI-video service or paid asset subscription is required. Check the licence of any downloaded model, font, sound or texture before including it.

## 4. Production order

### Stage A — character bible and model pack
1. Preserve the original Sabnam model-sheet PNG.
2. Draw front, three-quarter, profile and rear turnarounds.
3. Draw expression atlas, eye/blink sheet, mouth chart, hand poses and body-action poses.
4. Lock the same face geometry, glasses, hair silhouette, body proportions, bangles, white sari, red border pattern and red blouse.
5. Create clean transparent layers for head, hair, torso, arms, hands, sari/pallu, glasses and jewellery.
6. Approve the model pack before building the full animation.

### Stage B — locations and reusable props
1. Paint all locations from the supplied reference images.
2. Build each background in foreground, midground and background layers.
3. Paint hospital, staff room, dusk street, home approach, home, bathroom, kitchen/dining, bedroom, mirror and balcony.
4. Build reusable props and contact poses.
5. Approve every background at 1920 × 1080.

### Stage C — storyboard and timing
1. Keep the canonical story order and 50 internal beats.
2. Board the action, camera framing, screen direction, eyelines and transitions.
3. Confirm the complete five-minute timing in one animatic.
4. Use the existing HybridWeb page only as a timing/continuity preview, not as final artwork.

### Stage D — animation
1. Create a single five-minute Tahoma2D project with one continuous timeline and scene sections.
2. Animate keys, breakdowns and in-betweens.
3. Use hand-drawn replacement drawings for close-ups, expressions, hands and fabric contact.
4. Use cut-out rigs sparingly for repeatable movement; preserve the hand-drawn anime aesthetic.
5. Keep props physically attached to the correct hand or surface.
6. Use held drawings in quiet beats and more drawings for complex action. Render the final timeline at 60 fps.

### Stage E — clean-up and colour
1. Clean linework and maintain line weight.
2. Use the approved colour model and costume palette.
3. Check eyes, glasses, fingers, bangles, hair and sari-border pattern.
4. Review frame-by-frame for off-model changes, flicker and prop continuity.

### Stage F — backgrounds and compositing
1. Import layered painted backgrounds.
2. Add restrained parallax, atmospheric depth and motivated camera moves.
3. Maintain consistent time-of-day progression and the half moon.
4. Composite soft shadows and subtle lighting without obscuring the character.

### Stage G — audio and final master
1. Create original music and sound effects or use properly licensed recordings.
2. Mix dialogue/ambience/foley/music in Audacity.
3. Assemble all picture and sound into one continuous 300-second master.
4. Encode 1920 × 1080 at 60 fps.
5. Verify with ffprobe and watch the complete file.

## 5. Repository source-of-truth
- Character identity and visual continuity: Production/CharacterDesign/
- Immutable supplied references: Production/CharacterDesign/References/
- Asset registry: Production/AssetPool/asset-pool.json
- Traditional production instructions: Production/Traditional2D/README.md
- Browser timing preview: Animation/HybridWeb/
- Traditional scene sources and exports: Production/Traditional2D/Scenes/ and Production/Traditional2D/Exports/

## 6. Quality gates
- [ ] Approved Sabnam turnaround and expression atlas.
- [ ] Permanent white sari/red border/red blouse matches the supplied reference in every scene.
- [ ] All ten environment references have been visually checked and mapped to painted backgrounds.
- [ ] Hands visibly interact with apron, handbag, phone, glasses, food, book and pencil.
- [ ] No costume, face, hair, glasses or bangle discontinuity.
- [ ] Natural blinking, breathing, eye direction and emotional acting.
- [ ] Clean linework and stable colours without frame flicker.
- [ ] One continuous five-minute story with readable transitions.
- [ ] Original/licensed synchronized soundtrack.
- [ ] One verified 1080p, 60 fps master file with correct duration and playable audio.

## 7. Current status
The current browser renderer is an animatic and must not be called the finished film. The traditional animation project, final character layers, painted backgrounds, scene animation and sound mix still need to be produced and reviewed. GitHub Actions may validate assets and package renders, but a free desktop animation tool is the authoring environment for the final hand-drawn work.
