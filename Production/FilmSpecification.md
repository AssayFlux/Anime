# Film Production Specification

## Canonical film

| Property | Locked value |
|---|---|
| Title | The Queen of Her Own Quiet Little World |
| Protagonist | Sabnam |
| Runtime | 5 minutes exactly (300 seconds) |
| Frame rate | 60 fps |
| Total frames | 18,000 (0–17,999) |
| Resolution | 1920 × 1080, 16:9 |
| Story structure | One continuous narrative and one master video |
| Internal organization | 50 six-second shot beats; not separate clips or deliverables |
| Setting | West Bengal, India |
| Story period | 31 Dec 2026 through midnight into 1 Jan 2027 |
| Production stack | HTML, CSS, vanilla JavaScript and browser-native APIs only |

## Canonical story

The complete narrative and 50-beat continuous-film timing map are in [CompleteStoryTreatment.md](Story/CompleteStoryTreatment.md). The 50 timing entries are internal camera/animation beats within one film timeline. They must never be exported as 50 individual videos.

## Timing invariant

- 50 internal beats × 6 seconds = 300 seconds.
- 300 seconds × 60 fps = 18,000 frames.
- Frame indices are 0 through 17,999 inclusive.
- Midnight occurs at film time 04:36, at frame 15,960.
- The final title and reflective line resolve during the final six seconds.
- Any editorial adjustment must preserve the five-minute total and midnight sequence order.

## Story continuity locks

- Sabnam is 24, Bengali, approximately 160 cm, fair with a warm light-brown undertone, soft oval face, rounded cheeks, delicate jaw and nose, deep dark-brown eyes, rounded transparent glasses and long thick slightly wavy jet-black hair to mid-back.
- Both wrists carry beautiful bangles in every part of the film; never remove them.
- Duty: white Bengali saree with red patterned border, matching red blouse, white nursing apron, small ladies' watch and glasses. No bindi, earrings or necklace.
- Staff room: fold the apron; remove the watch and put it into the handbag. Bangles remain.
- Home: modest comfortable clothes; no bindi, earrings or necklace.
- Glasses are removed only for face-washing and sleep. Restore them immediately after washing and immediately after sitting up after sleep.
- Balcony preparation: light-maroon silk saree with intricate design and a distinctly different blouse; jhumka earrings, delicate chain with small heart locket and small red bindi are introduced only here.
- Balcony jewellery and outfit persist through the final frame.
- West Bengal winter around 16°C; clear crisp air and gentle breeze. No snow, frost, rain, heavy fog or visible breath clouds.
- The balcony sky and drawing show a half-illuminated moon, never a full moon.
- Balcony props: comfortable sofa, plants, warm lamp, wooden table, sketchbook, pencils, phone and *পথের পাঁচালী*.

## Midnight email — exact approved copy

Triggered immediately after the phone changes to 12:00 AM on 1 January 2027.

**From:** founder@assayflux.com  
**Subject:** Happy New Year, Sabnam!  
**Body:** Sabnam, Happy New Year! May this year bring you happiness, courage, and beautiful growth. Wishing you a wonderful year ahead.

Show one incoming email notification and one subtle, original two-note chime. Do not alter the sender, subject or body.

## Ending

- THE QUEEN OF HER OWN QUIET LITTLE WORLD
- HAPPY NEW YEAR 2027
- “Some people don't need to conquer the world to be extraordinary. They only need to make their little corner of it beautiful.”

## Browser-only production

The film is authored and played as one deterministic browser timeline using HTML, CSS, vanilla JavaScript, Canvas 2D/SVG and browser-native APIs. No Godot, Python, Colab, FFmpeg, external video-generation service or server-side render pipeline is part of the production plan.

The single master recording is exported as one browser-supported video file. WebM is the dependable browser target; MP4 is used only if the active browser explicitly supports the required MediaRecorder MIME type. Do not label one format as another.

## Visual quality target

Premium Japanese 2D anime feature-film aesthetic: consistent reusable Sabnam model, expressive restrained acting, detailed saree and hair, painted environments, coherent props, cinematic camera, gentle parallax, warm/cool lighting contrast and subtle original sound. The current procedural canvas is only an animatic placeholder and must not be called finished artwork.

## Acceptance checklist

- [ ] One continuous five-minute film and one final master file.
- [ ] Exactly 18,000 frames at target 60 fps.
- [ ] 50 internal six-second beats; no separate clip export.
- [ ] Sabnam's face, glasses, hair, body proportions and bangles remain consistent.
- [ ] Correct watch/apron and jewellery timing.
- [ ] Half moon throughout relevant balcony shots.
- [ ] Exact 11:59 to 12:00 date transition and email copy.
- [ ] Fireworks, smile, title and final quote appear in the correct order.
- [ ] Browser export format is accurately identified and verified.
