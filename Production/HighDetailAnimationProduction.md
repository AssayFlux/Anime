# High-Detail Anime Production — Sabnam

## Goal

Create one continuous five-minute illustrated 2D anime film in the browser. The 50 six-second entries are internal shot beats within one master timeline, not separate clips. The current procedural canvas is an animatic placeholder, not final anime artwork.

## Delivery lock

- One master film, exactly 300 seconds.
- Target 60 fps, 18,000 frames (0–17,999).
- 1920 × 1080, 16:9.
- HTML, CSS, vanilla JavaScript, Canvas 2D/SVG, Web Audio API and browser-native recording only.
- Premium Japanese 2D feature-film language: delicate controlled linework, painted environments, restrained facial acting, carefully observed hands, layered hair, detailed saree folds and motivated cinematic lighting.

## Required art assets

1. One reusable Sabnam master model: front, three-quarter, profile and rear views; stable face/body proportions, glasses, hair and bangles.
2. Expression atlas: attentive, caring smile, tired-but-peaceful, sleepy, awakening, thoughtful, focused sketching, quiet wonder and warm New Year smile.
3. Costume/pose library: duty saree + apron, home outfit, balcony light-maroon silk saree with distinctly different blouse.
4. Painted environments: hospital corridor/ward and staff room, West Bengal winter sunset street, home/kitchen/dining, bedroom and balcony.
5. Reusable props: handbag/watch/apron, phone and exact email UI, glass of water, meal, sofa, plants, lamp, sketchbook, pencils and Bengali book.
6. Reusable hand poses for apron, handbag, phone, glass, food, glasses, book and pencil.

## Single-model animation approach

Use one layered character rig across all 50 internal shot beats. Animate with key poses and controlled in-betweens. Use hand-drawn replacement poses for facial close-ups, hand interactions and saree contact where needed. Keep output cadence at 60 fps; do not confuse output frame rate with the number of unique drawings.

Required actions include apron removal/folding, watch placed into handbag, sunset photography, home change, glasses off/on at washbasin, meal handling, glasses placed beside bed, sleeping, waking and immediate glasses restoration, hair arrangement, balcony dressing, jewellery placement, sketching, phone countdown and email reading.

Secondary motion is motivated only: hair, saree pallu, bangles, plant leaves and subtle lamp/fabric response to the mild winter breeze.

## Continuity and lighting

- Both bangles remain on both wrists in every frame.
- Duty: white saree/red border, matching red blouse, white apron, small ladies' watch; no bindi, earrings or necklace.
- Staff room: fold apron; remove watch and place in handbag.
- Home/rest: comfortable clothes; no balcony jewellery.
- Glasses removed only for face-washing and sleep; restored immediately afterwards.
- Balcony preparation only: light-maroon silk saree with intricate design, distinct blouse, jhumkas, thin heart-locket chain and small red bindi.
- West Bengal winter around 16°C, clear air and gentle breeze; no snow, frost, heavy fog or visible breath clouds.
- Half-illuminated moon in every relevant balcony/sky/drawing/fireworks view; never a full moon.
- Balcony lighting balances cool moonlight and a warm lamp. Protect the eyes behind transparent glasses from large glare.

## Single master timeline

The authoritative timing map is in `Production/Story/CompleteStoryTreatment.md`: 50 internal beats × 6 seconds = 300 seconds = 18,000 frames. Midnight is at 04:36 (frame 15,960). All scene transitions, dissolves and cuts happen within this one timeline. The final renderer exports one continuous video file.

## Quality gates

- Review model artwork against the user reference and character rules.
- Approve face, glasses, hair, full-body proportions and costume states before animating all shots.
- Review representative close-up, full-body, fabric interaction, prop contact and balcony lighting.
- Watch the full five-minute playback for continuity and emotional pacing.
- Verify one exported master file's duration, resolution, frame rate, audio and successful playback before calling it final.

## Honest status

A functioning timeline or geometric placeholder does not equal a finished anime film. The layered Sabnam model, detailed backgrounds, shot-specific acting, complete sound mix and verified one-file export must all be completed and reviewed.
