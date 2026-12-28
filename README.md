# Sabnam — The Queen of Her Own Quiet Little World

**One continuous five-minute browser-made anime film.**

<video controls playsinline width="100%" src="https://assayflux.github.io/Anime/Sabnam-Latest.webm">Your browser does not support HTML video. <a href="https://assayflux.github.io/Anime/">Open the latest film player</a>.</video>

▶ **[Open the latest film player](https://assayflux.github.io/Anime/)** · [Build history and downloadable artifacts](https://github.com/AssayFlux/Anime/actions/workflows/build-film.yml)

The player is updated after a successful GitHub Actions render and Pages deployment. One-time setup: open **Settings → Pages** and set the build/deployment source to **GitHub Actions**. If the player is not available yet, download the **sabnam-film** artifact from the latest successful workflow run.

## Locked film specification

| Item | Value |
|---|---|
| Runtime | 05:00 / 300 seconds |
| Target | 60 fps · 1920×1080 · 16:9 |
| Timeline | 18,000 frames |
| Story | West Bengal, 31 Dec 2026 → 1 Jan 2027 |
| Technology | HTML, CSS, vanilla JavaScript |
| Deliverable | One continuous master video, not 50 clips |

## Canonical asset pool

All recurring characters, costumes, props, environments and effects use stable IDs in the [Character & Thing Pool](Production/AssetPool/ASSET_POOL.md) and its [machine-readable registry](Production/AssetPool/asset-pool.json). Check the matching reference image before creating or rendering any asset. See the [visual reference audit](Production/CharacterDesign/References/VISUAL_REFERENCE_AUDIT.md) for inspected and pending images.

## Canonical story and continuity

The source of truth is [the complete story treatment](Production/Story/CompleteStoryTreatment.md), supported by [the machine-readable film specification](Production/FilmSpecification.json).

- Sabnam remains the same adult Bengali woman throughout.
- Beautiful bangles stay on both wrists in every scene.
- The small ladies' watch is duty-only and is put in her handbag in the staff room.
- Glasses are removed only for face-washing and sleep, then restored immediately.
- Balcony look: light-maroon silk saree with a distinct blouse, jhumkas, heart locket, small red bindi, glasses and bangles.
- West Bengal winter is approximately 16°C; the balcony moon is half illuminated.
- Immediately after midnight, one email arrives from founder@assayflux.com with the exact approved message in the story treatment.

## Repository map

- Animation/HybridWeb/ — browser studio, timeline, preview and one-file export.
- Production/Story/ — canonical story and 50 internal six-second beats.
- Production/CharacterDesign/ — character identity, wardrobe and continuity.\n- Production/AssetPool/ — canonical character, costume, prop, environment and effect registry; every scene resolves from this pool.
- Production/CharacterDesign/References/ — supplied visual references.
- Production/FilmSpecification.json — machine-readable production lock.
- Audio/Cues/ — original soundtrack and sound cue plan.
- .github/workflows/build-film.yml — automated browser export and Pages deployment.

## Build

1. Open Actions → Build Sabnam Film, then run the workflow manually (or push a relevant source change).
2. Chromium opens the HTML/CSS/JavaScript studio and triggers its single-master export.
3. The browser video is uploaded as the sabnam-film artifact.
4. A player page and the latest video are deployed to GitHub Pages.

The render takes approximately five minutes of real time. The workflow preserves the actual browser recording extension; it does not relabel WebM as MP4.

## Honest production status

The current canvas is a **procedural animatic with geometric placeholder artwork**, not a finished anime film. The story, timeline and continuity are documented, but the detailed approved Sabnam model, painted environments, shot-specific acting and synchronized original soundtrack remain to be produced and reviewed. An automated placeholder export must not be described as the finished film.

See [the repository audit](Production/REPOSITORY_AUDIT.md) and [the production pipeline plan](Production/AnimationPipelinePlan.md).
