# High-Detail Animation Production — Sabnam

## Goal

Replace the current procedural Godot blockout with a genuine illustrated 2D anime short. The existing 210-second timeline is a timing prototype, not a final visual style. A final render must never be labelled finished while it still uses the geometric stand-in character or placeholder environments.

## Delivery lock

- 1920×1080, 60 FPS, 12,600 frames, 210 seconds.
- Japanese 2D feature-film visual language: delicate controlled linework, painted environments, expressive but restrained facial acting, carefully observed hands, layered hair, detailed saree folds and motivated cinematic lighting.
- Preserve the approved Sabnam reference and character bible. Do not redesign her identity.
- All source artwork remains editable in Krita (.kra); Godot consumes exported transparent PNG layers and painted backgrounds.
- Artwork status and approval are tracked in `Animation/GodotProject/assets/asset_manifest.json`.

## Required asset groups

1. **Character master model:** front, three-quarter, profile and rear views; stable head/body proportions, glasses, hair silhouette and bangles.
2. **Expression atlas:** tired, calm, thoughtful, sleepy, surprised and warm-smile expressions, with eyelid and mouth variants.
3. **Wardrobe/pose library:** duty saree + apron, home outfit, and balcony light-maroon silk saree with a distinctly different blouse. Keep wrists/accessories continuous with the canonical wardrobe specification.
4. **Painted environments:** hospital corridor/staff room, winter sunset street, home/bedroom and balcony. Each background should have foreground/midground/background layers for parallax and camera movement.
5. **Story props:** handbag/watch, phone and email UI, glass of water, food, sofa, plants, lamp, sketchbook, pencils and Bengali book.

## Animation approach

- Use a layered 2D cut-out rig for repeatable body motion, with hand-drawn replacement poses for hands, face, saree interactions and close-up acting.
- Animate at the locked 60 FPS output cadence. Use deliberate held drawings and controlled in-betweens where appropriate; do not confuse output FPS with the number of unique drawings.
- Build each action around readable contact: apron removal, watch placed in handbag, phone photograph, meal handling, water glass, hair arrangement, saree/jewellery preparation, pencil drawing and email reading.
- Add secondary motion only when motivated: loose hair, saree pallu, bangles, plant leaves and soft lamp/fabric response to the mild winter breeze.
- Use parallax and restrained camera pushes/pans. Avoid a single static full-body pose reused across every beat.

## Lighting and continuity

- Hospital: cool-neutral daylight with soft interior bounce.
- Sunset: warm amber/pink edge light, readable silhouettes and painted West Bengal street detail.
- Home: warm practical pools and intimate shadows.
- Balcony: clear crisp winter night around 16°C, cool moonlight balanced by a warm lamp; no snow, frost, heavy fog or visible breath clouds.
- Nursing shift: white saree with red border, matching red blouse and white apron; small watch and bangles on both wrists. No bindi/necklace/earrings.
- Staff room: watch removed and put into handbag; bangles remain.
- Home/rest: home clothes, bangles remain; no balcony jewellery.
- Balcony preparation only: light-maroon silk saree, distinct blouse, jhumkas, thin chain with small heart locket and red bindi. Bangles remain.

## Approval gates

- Every required group in the asset manifest has a source file and all listed exports.
- Character artwork is reviewed against the approved reference and consistency rules.
- A representative close-up, full-body shot, fabric interaction and balcony lighting test are reviewed before the full render.
- Final render workflow must fail closed unless the manifest marks every group approved and explicitly authorizes final rendering.
- The current animatic can continue to be used for timing review, but must be labelled as a blockout.

## Delivery for email

The final delivery should include the H.264 MP4 master, a compact preview, and optionally a short cover still. Verify the final file's duration, 60 FPS, 1920×1080 dimensions, audio stream and successful full decode before sharing. Keep the original gentle score mixed under dialogue-free ambience and the subtle two-note midnight email chime.
