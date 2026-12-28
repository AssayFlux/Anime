# Repository Audit — Fresh Five-Minute Browser Plan

Audit baseline: main branch tree at the time of review. Canonical plan: one continuous 05:00 film, HTML/CSS/vanilla JavaScript, 60 fps target, 1920×1080, one master video.

## Executive result

The repository contains a detailed five-minute story treatment, character continuity documentation, a browser preview and a single-file MediaRecorder export. It did not contain a root README or a GitHub Actions workflow. It does not contain a verified final anime render or a completed synchronized audio export.

The current Animation/HybridWeb/film.js draws a procedural geometric animatic. It can demonstrate the master timeline and rough story order, but it is not the detailed anime character and environment artwork described by the production target.

## Inventory

| Area | Files found | Audit result |
|---|---|---|
| Browser studio | index.html, style.css, film.js, local README | Present; geometric placeholder renderer |
| Story | CompleteStoryTreatment.md | Five-minute story and 50 internal beats |
| Film specification | Markdown and JSON | Five-minute / 18,000-frame lock |
| Character design | Bible, identity, palette, proportions, outfit, expression, animation, consistency, manifest | Present; stale source paths identified |
| Visual references | Six image assets plus folder README | All six descriptively named and assigned; three visually inspected directly, three roles user-confirmed |
| Sound | SoundtrackCueSheet.md | Cue plan exists; actual synchronized soundtrack is not implemented |
| Automation | No workflow in audited tree | Missing before this update |
| Landing page | No root README in audited tree | Missing before this update |

## Reference files currently present

- Sunset-Homecoming.jpg
- Hospital-Corridor.jpg
- Balcony-Night.jpg
- Dining-Kitchen.png
- Sabnam-Bedroom.png
- Sabnam-Model-Sheet.png

The earlier path file_000000002edc9211b4126dd4381d0375.png and Sabnam_Concept.svg are not in the current directory listing. Do not silently map either old path to a different image. The six current reference files have descriptive filenames. The three user-identified home references still require direct visual-detail QA.

## Story and character locks verified

- Sabnam is 24, Bengali, approximately 160 cm, with the specified face, deep-brown eyes, transparent rounded glasses and long thick slightly wavy jet-black hair.
- Bangles remain on both wrists throughout.
- The small ladies' watch is duty-only and is put in her handbag in the staff room.
- The apron is folded and put away in the staff room.
- Glasses are removed only for face-washing and sleep, then restored immediately.
- Balcony look is the light-maroon silk saree and distinct blouse, jhumkas, heart locket, small red bindi, glasses and bangles.
- West Bengal winter is approximately 16°C, with clear air and a gentle breeze.
- The balcony moon is half illuminated, never full.
- Immediately after midnight, one email arrives from founder@assayflux.com with the exact approved subject and body in the story treatment.

## Gaps and risks

1. Artwork: no approved layered Sabnam model or painted backgrounds are wired into the renderer.
2. Acting: the 50 beat labels are not equivalent to completed shot-specific acting, hand contact, costume transitions or prop animation.
3. Audio: the cue sheet is a plan; the current master export captures the canvas stream only.
4. Verification: a generated file still needs duration, dimensions, frame rate, audio-track and playback checks.
5. Automation: the workflow added by this update must complete one successful run before it can be called operational.
6. Reference traceability: old paths to absent image/SVG files must be removed from canonical character docs.

## Automation added

.github/workflows/build-film.yml opens the browser studio in Chromium, triggers the one-film export, saves the actual browser recording as one file, uploads the sabnam-film Actions artifact and deploys a player page with the video to GitHub Pages.

The player URL is https://assayflux.github.io/Anime/ after Pages is enabled for the repository and a successful deployment completes. The workflow does not create 50 video files.

## Status vocabulary

- Implemented: present and inspectable in the repository.
- Automated: performed by the workflow after a successful run.
- Planned / pending: documented but not yet implemented or approved.
- Verified final: only after the generated master is watched and its technical properties and continuity have been checked.

A successful browser export is not equivalent to finished anime artwork. Do not mark the project complete until the detailed model, backgrounds, acting, sound mix and final master pass review.


## Documentation synchronization completed

The canonical story, film specification, browser studio README, character bible, identity data, consistency rules, palette/proportions notes, animation/expression library headings, reference manifest and reference-folder README have been checked against the five-minute single-master plan. Missing legacy reference paths have been removed from the active character-reference documentation. The repository root README now contains a video embed pointed at the stable GitHub Pages WebM path; the workflow publishes that path after a successful Chromium render.


## Character & thing pool update

A canonical reusable asset registry now lives at `Production/AssetPool/asset-pool.json`, with a human-readable guide at `Production/AssetPool/ASSET_POOL.md`. It assigns stable IDs to Sabnam, costume states, recurring props, environments and effects. Three references were visually inspected directly (character sheet, hospital corridor and balcony night). The remaining three have user-confirmed roles: journey-home sunset, attached kitchen/dining area and simple Indian bedroom; direct visual-detail QA remains. The GitHub Actions workflow now validates the asset-pool JSON and confirms all referenced image paths exist before attempting a render.
