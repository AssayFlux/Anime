# Animation Production Pipeline Plan

## 1. Locked film targets

- Film: **The Queen of Her Own Quiet Little World**
- Lead character: **Sabnam**
- Runtime: **210 seconds**
- Frame rate: **60 FPS**
- Resolution: **1920 × 1080**
- Total output: **12,600 frames**, numbered 0–12,599
- Structure: **one continuous story**. The 20 timed coverage beats in the story treatment are timing and camera-planning units, not separate scenes.
- Canonical narrative, character identity, wardrobe rules, camera treatment and colour script remain governed by the existing production documents. This plan does not rewrite story events.
- Weather lock: West Bengal mild winter, approximately 16°C from evening through midnight; clear crisp air and a gentle breeze only. Keep the balcony cozy through its warm lamp, with subtle plant and saree-pallu movement; no snow, frost, heavy fog or extreme-cold effects.

## 2. Recommended toolchain

### Artwork and hand-drawn animation — Krita

Use Krita for:
- Sabnam's approved model, expression and pose drawings.
- Saree, blouse, apron, earrings, bindi, glasses and prop artwork.
- Painted hospital, staff room, street, home, bedroom and balcony backgrounds.
- Hand-drawn accents and selected frame-by-frame actions where rigging would look mechanical.

Keep source .kra files layered and editable. Export clean transparent PNG layers or numbered image sequences for the animation project. Keep character parts and props on separate layers wherever practical.

### Animation, camera and compositing — Godot 4

Godot is the central editable animation project. Use:
- Node2D and reusable scenes for characters, props and environments.
- AnimationPlayer / animation libraries for key poses, timing and reusable motion.
- Camera2D for pans, pushes, tracking simulation and framing.
- Layered parallax for depth in painted environments.
- Canvas lighting, carefully controlled overlays and compositing for the established lighting design.
- A frame-driven timeline controller so every rendered frame can be reproduced at an exact frame number.

Build Sabnam as a reusable 2D character assembly, not a flattened image. Keep face, eyes, glasses, hair, torso, arms, hands and outfit components separable where the approved artwork permits. Use hand-drawn replacement poses for expressive close-ups and complex hand interactions.

Godot's command-line Movie Maker can render project output and supports fixed-FPS operation. For reliable chunk rendering, implement a project render script that seeks to an exact frame, evaluates animation at that frame time, and writes numbered PNG frames. Do not rely on real-time playback speed to determine frame accuracy.

### Sound and music — LMMS + Audacity

- Compose an original instrumental score in LMMS.
- Edit, layer, clean and mix the score and recorded/generated ambience in Audacity.
- Keep the editable project, cue sheet and exported WAV masters in the repository.
- Use only original recordings, original compositions or assets with clearly documented licences. Do not use an unlicensed commercial song or a recognisable copyrighted melody.

### Final video — FFmpeg

Use FFmpeg to:
- Assemble ordered image sequences at exactly 60 FPS.
- Mix the final stereo soundtrack.
- Encode a high-quality review master and a delivery MP4.
- Verify duration, frame count, resolution, frame rate, audio stream and playback integrity.

## 3. Sound direction: subtle, sweet and intimate

The soundtrack should feel gentle, warm, human and quietly hopeful. It must never turn the film into a dramatic trailer or overpower the small everyday actions.

### Music palette

- A soft felt-piano motif as the emotional centre.
- Very light warm sustained strings or an airy pad, used sparingly.
- Occasional delicate bell-like or celesta notes, never sugary or loud.
- No vocals, heavy percussion, big orchestral hits or aggressive bass.
- A simple original four-note motif can recur in subtly changed harmony as Sabnam moves from work to home and finally to her balcony.

### Music and ambience cue plan

| Story passage | Sound treatment |
|---|---|
| Hospital afternoon | Music begins very quietly. Soft hospital room tone, distant corridor movement and restrained fabric sounds. |
| Apron removal and staff room | Keep the score sparse. Let the apron fold, the small ladies' watch being removed and put into her handbag, and small fabric/bangle movements remain audible. No post-duty earring, necklace or bindi dressing happens here. |
| Hospital exit and sunset | Introduce a gentle piano phrase and faint outdoor air/birds. Let the sunset breathe. |
| Journey home and meal | Warm, unobtrusive room tone; quiet footsteps, keys/door, kitchen and table foley. Keep each sound natural and low. |
| Rest and sleep | Music thins into a soft sustained texture; room tone becomes calm. Avoid an abrupt musical stop. |
| Moonlit awakening and water | A few isolated piano notes, quiet night ambience and restrained water/glass sounds. |
| Saree and balcony | Bring back the main motif with a little more warmth. Include subtle night air and distant city ambience. |
| Drawing and countdown | Keep the music intimate; pencil-on-paper and phone handling are delicate foreground details. |
| Midnight email notification | Immediately after the clock changes to 12:00 AM, show a new email from **founder@assayflux.com**, subject **“Happy New Year, Sabnam!”**. The body reads: “Sabnam, Happy New Year! May this year bring you happiness, courage, and beautiful growth. Wishing you a wonderful year ahead.” Add one delicate, warm two-note email chime—short, soft and clearly audible, never a loud generic alert. Let the music dip slightly so the notification feels intimate. Keep phone handling foley subtle. |
| Midnight and fireworks | A small, tender harmonic lift. Fireworks should sound distant and soft, with no harsh explosions. The email arrives immediately after midnight; allow a brief musical breath while Sabnam reads it, then let the gentle motif bloom as she smiles and watches the fireworks. Resolve gently under the title and final reflective line. |

The score should be continuous in emotional flow, with gentle transitions rather than hard scene-like music cuts. Mix the music below meaningful foley and ambience. Keep headroom; avoid clipping and excessive loudness. Deliver a 48 kHz, 24-bit stereo WAV master alongside the final video.

## 4. Repository structure to build

The current repository is a production-documentation repository. Add the implementation structure gradually, keeping the existing story and character documents as the source of truth.

    /
    ├── .github/
    │   └── workflows/
    │       ├── validate-project.yml
    │       ├── render-preview.yml
    │       └── render-final.yml
    ├── Production/
    │   ├── AnimationPipelinePlan.md
    │   ├── FilmSpecification.md
    │   ├── FilmSpecification.json
    │   ├── Story/
    │   └── CharacterDesign/
    ├── Animation/
    │   ├── GodotProject/
    │   │   ├── project.godot
    │   │   ├── scenes/
    │   │   ├── scripts/
    │   │   ├── animation/
    │   │   ├── backgrounds/
    │   │   ├── characters/
    │   │   ├── props/
    │   │   └── render/
    │   └── KritaSource/
    │       ├── Sabnam/
    │       ├── Environments/
    │       └── Props/
    ├── Audio/
    │   ├── MusicProject/
    │   ├── Ambience/
    │   ├── Foley/
    │   ├── Cues/
    │   └── Masters/
    ├── Tools/
    │   ├── validate_timeline.py
    │   ├── render_chunk.gd
    │   ├── assemble_video.py
    │   └── verify_master.py
    └── Exports/
        ├── Preview/
        └── Final/

Generated frames, caches and large intermediate renders should normally be workflow artifacts or local build outputs, not committed to Git. Use Git LFS selectively for large editable source assets if ordinary Git storage becomes unsuitable. Keep all third-party asset licences recorded.

## 5. GitHub Actions automation

### A. validate-project.yml — every pull request and push

Checks should include:
1. JSON syntax and film-specification values.
2. Exactly 210 seconds, 60 FPS, 1920×1080 and 12,600 frames.
3. Story/character continuity files exist.
4. No missing referenced source assets.
5. Godot project imports and opens in headless validation mode.
6. GDScript and Python tool checks pass.
7. Audio cue metadata and asset licence manifest are valid.

This is the fast quality gate. It should not render the complete film.

### B. render-preview.yml — manual dispatch and selected changes

- Accept a frame range or a named preview range.
- Render a small review proxy at the intended aspect ratio and frame rate.
- Upload the preview video and logs as workflow artifacts.
- Use this for checking character proportions, glasses, saree continuity, lighting, camera movement, timing and sound synchronisation before approving a sequence.

### C. render-final.yml — manual release workflow

- Require an explicit manual dispatch and a validated commit.
- Render deterministic frame chunks, initially 600 frames (10 seconds) per chunk.
- Use a bounded matrix concurrency rather than launching every chunk at once.
- Verify every chunk's first/last frame and expected frame count.
- Assemble chunks in numerical order; mix the approved WAV master.
- Run final technical verification and upload the master as a workflow artifact or publish it as a release asset.

A full render may be too slow or storage-intensive for a standard hosted runner. GitHub-hosted jobs have a maximum execution duration, and standard runners are CPU/memory constrained. Use Actions for validation, previews and manageable render chunks. For the final 1080p render, prefer a suitably provisioned self-hosted workstation runner if available; otherwise benchmark a short hosted-runner chunk before committing to the full render. Do not assume a GPU is available on a standard hosted runner.

### Workflow safety and reproducibility

- Pin third-party Actions to reviewed version tags or commit SHAs.
- Grant the minimum required GITHUB_TOKEN permissions.
- Do not store credentials in source files.
- Cache only dependencies, not authoritative render outputs.
- Name artifacts with the commit SHA and frame range.
- Preserve render logs and a manifest containing the engine version, project revision, frame range and output checksum.

## 6. Production stages and approval gates

### Stage 1 — Technical foundation
Create the Godot project, frame-driven timeline, render test and folder structure. Prove a 60 FPS 1080p test render and exact frame seeking before creating the full animation.

**Gate:** A short test sequence renders repeatably at the exact requested frame numbers.

### Stage 2 — Character and environment assets
Prepare Sabnam's approved reusable character assembly, expressions, outfit variants and essential props. Build layered environments from the existing colour and lighting treatment.

**Gate:** Sabnam remains on-model; glasses and hair stay consistent; bangles appear on both wrists throughout; the ladies' watch appears during duty and is removed on reaching the staff room; no jhumkas, necklace or bindi appear until the dedicated balcony getting-ready passage; the balcony outfit is light-maroon silk with intricate design and a distinct blouse.

### Stage 3 — Animatic and camera blocking
Build the entire 210-second timeline with temporary artwork. Implement the 20 existing timed coverage beats as continuous camera/timing coverage, not separate scenes. Verify every action fits the established timing.

**Gate:** The complete film plays from frame 0 to 12,599 with no timing gaps or story changes.

### Stage 4 — Animation and lighting
Replace placeholders with final artwork. Animate character actions, expressions, hands, hair, fabric and props. Add parallax, camera movement, lighting and compositing in controlled passes.

**Gate:** Review each passage for character consistency, believable contact, readable staging and continuity.

### Stage 5 — Sound production
Create the original gentle score, ambience and foley. Add one subtle, original two-note email notification at the midnight email beat. Align musical transitions and effects to the established actions and midnight transition.

**Gate:** Review the full film with sound at normal listening volume; music remains subtle and every important small sound remains clear.

### Stage 6 — Final render and delivery
Render validated chunks, assemble them, mix the audio and run automated verification. Keep the editable project and source assets alongside the delivery master.

**Gate:** Confirm exactly 12,600 frames at 60 FPS, 1920×1080, 210 seconds, complete stereo audio and no missing/corrupt frames.

## 7. Final deliverables

1. Editable Godot animation project.
2. Editable Krita source artwork.
3. Original music project and final WAV soundtrack.
4. Ambience/foley cue sheet and licensed-asset manifest.
5. Reproducible render and validation scripts.
6. GitHub Actions workflows and render logs.
7. Final 1920×1080, 60 FPS MP4 master.
8. Optional high-quality image-sequence archive for preservation.

## 8. Immediate next implementation step

Build only the technical foundation first: repository folders, a minimal Godot project, an exact-frame render test, and the first GitHub Actions validation workflow. Do not begin bulk animation production until the frame-accurate test succeeds.

---

## Technical references

- [Krita animation manual](https://docs.krita.org/en/user_manual/animation.html)
- [Krita audio for animation](https://docs.krita.org/en/reference_manual/audio_for_animation.html)
- [Godot command-line documentation](https://docs.godotengine.org/en/stable/tutorials/editor/command_line_tutorial.html)
- [Godot creating movies](https://docs.godotengine.org/en/stable/tutorials/animation/creating_movies.html)
- [GitHub Actions limits](https://docs.github.com/en/actions/reference/limits)
- [GitHub-hosted runners](https://docs.github.com/en/actions/reference/runners/github-hosted-runners)
- [FFmpeg documentation](https://www.ffmpeg.org/ffmpeg.html)
