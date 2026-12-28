# Sabnam Hybrid 2D Anime Production

This is a browser-based 50-shot production prototype for “The Queen of Her Own Quiet Little World”.

## Run
Open Animation/HybridWeb/index.html in a modern desktop browser, preferably through a local web server. No GPU, Python ML stack, or video-generation model is required for this procedural 2D prototype.

## Features
- Complete 50-shot timeline, exactly 210 seconds at 60 fps timing.
- Persistent procedural character design across shots.
- Scene backgrounds, balcony plants, star field, half-illuminated moon, phone/email overlays and final title.
- Preview individual shots or play the complete sequence.
- Export individual clips or all 50 as browser-recorded WebM.

## Export pipeline
The browser exports clip1.webm through clip50.webm. Recording timing depends on the browser/device, so treat these as shot renders and inspect them. Convert to MP4 in Colab with FFmpeg, enforce 1920x1080/60fps, and assemble only after review.

Example:
ffmpeg -i clip1.webm -vf "scale=1920:1080:flags=lanczos,fps=60,format=yuv420p" -c:v libx264 -preset medium -crf 18 -an clip1.mp4

## Continuity canon
Sabnam is 24, Bengali, about 160 cm, fair with warm light-brown undertone, soft oval face, rounded cheeks, large deep-brown eyes, rounded translucent glasses and long thick slightly wavy jet-black hair to mid-back.
- Beautiful bangles on BOTH wrists in every shot. Never remove them.
- Glasses come off only for face-washing and sleep. Put them back immediately after washing and immediately after sitting up after sleep.
- Duty: white Bengali saree with red patterned border, matching red blouse, white nursing apron, small ladies' wristwatch; no earrings, necklace or bindi.
- Home: modest comfortable clothes; bangles stay; no extra jewellery.
- Balcony: light-maroon silk saree and distinct matching blouse, jhumka earrings, thin chain with small heart locket, small red bindi, glasses and bangles.
- West Bengal winter around 16°C; gentle breeze; no snow, frost, rain or heavy fog.
- Balcony sky has a HALF-ILLUMINATED moon, never a full moon.
- Midnight email from founder@assayflux.com; subject “Happy New Year, Sabnam!”; exact body: “Sabnam, Happy New Year! May this year bring you happiness, courage, and beautiful growth. Wishing you a wonderful year ahead.”
- Exact final title and quote are burned as overlays by the animation renderer.

## Important quality note
This first version is a functional procedural 2D animatic, not a finished hand-painted feature-quality anime film. The character and environments are vector/procedural layers. For a premium finish, replace or augment these with approved layered PNG/SVG character artwork and painted backgrounds while retaining the shot timeline and continuity anchors. The approved master reference is stored in Production/CharacterDesign/References/.
