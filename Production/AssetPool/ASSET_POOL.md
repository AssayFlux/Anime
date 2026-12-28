# Sabnam — Character & Thing Pool

This is the canonical reusable asset library for the complete five-minute film. It is the source for character, costume, prop, environment and visual-effect continuity.

## Mandatory rule: check the reference first

Before creating or rendering an asset, look up its ID here and open its listed reference image. Reuse the same approved artwork in every shot. Never create a fresh interpretation of Sabnam or a recurring prop for an individual shot.

**Authority:** latest user-approved written specification → inspected supplied reference → approved derivative model/prop sheet → scene direction → individual frame. If a reference is not inspected, its content is unknown and the asset stays pending.

## Reference audit

| Reference | Canonical role / inspected details | Usage / correction |
|---|---|---|
| `Sabnam-Model-Sheet.png` | Character sheet: front, side and rear views; expressions; hairstyle; duty sari. | Canonical character guide; written rules require glasses except washing/sleep. |
| `Hospital-Corridor.jpg` | Hospital corridor; cream/sage walls, handrails, windows, chairs, plants and glass doors. | Hospital corridor environment. |
| `Balcony-Night.jpg` | Balcony with sofa, wooden table, lantern, plants, railing, rooftops and night sky. | Balcony layout; replace pictured full moon with story's half-illuminated moon. |
| `Sunset-Homecoming.jpg` | User-identified sunset during Sabnam's journey home. | Journey-home exterior / sunset passage. |
| `Dining-Kitchen.png` | User-identified dining area attached to the kitchen. | Sabnam eats seated at the dining table; keep dining and kitchen connected. |
| `Sabnam-Bedroom.png` | User-identified simple Indian-style bedroom. | Bedroom environment; preserve modest domestic character. |

The last three roles are user-confirmed. Their filenames and roles are now canonical; direct visual-detail QA is still required before inventing precise furniture, colours or layout.

## Character pool

### `CHR-SABNAM-001` — Sabnam
One specific 24-year-old Bengali woman from West Bengal, approximately 160 cm, naturally slim and graceful. Fair complexion with warm light-brown undertone; soft oval face, naturally rounded cheeks, delicate jaw and nose; expressive deep dark-brown eyes; long, thick, slightly wavy jet-black hair to mid-back. Large rounded transparent glasses are a defining feature.

**Always:** same face, eye spacing, hairline, hair mass, natural adult proportions and one beautiful bangle on each wrist.

**Glasses exceptions only:** briefly set aside for face-washing and placed beside the bed for sleep; put them back immediately after washing and immediately after waking.

**Never:** generic redesign, face drift, hair-length changes, changing bangles, removing either bangle, permanent flower clip/headphones, exaggerated makeup or fantasy-princess proportions.

## Costume pool

| ID | Costume | Time window | Fixed details |
|---|---|---|---|
| `CST-DUTY-001` | Nursing duty | Hospital duty | White Bengali saree, red patterned border, matching red blouse, white apron, duty watch, glasses, both bangles; no bindi/earrings/necklace |
| `CST-STAFF-001` | Staff-room transition | Staff room/departure | Apron folded away; watch put in handbag; duty saree remains; both bangles; no extra jewellery |
| `CST-HOME-001` | Home comfort | Home, meal, sleep, waking | Modest home clothes; both bangles; glasses except washing/sleep; no watch on wrist or balcony jewellery |
| `CST-BALCONY-001` | New Year's Eve | Balcony dressing through end | Light-maroon silk saree with intricate woven details; distinct matching blouse; jhumkas; thin chain with heart locket; small red bindi; glasses; both bangles |

The balcony blouse must not resemble or reuse the red nursing blouse. No bindi, earrings or necklace before the balcony dressing passage.

## Recurring prop pool

| ID | Prop | Continuity rule |
|---|---|---|
| `PROP-BANGLES-001` | Pair of bangles | Both wrists, entire film, never removed |
| `PROP-WATCH-001` | Small ladies' watch | Duty only; placed in handbag in staff room |
| `PROP-GLASSES-001` | Transparent glasses | On except washing and sleep; restore immediately |
| `PROP-APRON-001` | White nursing apron | Remove before staff room; fold and store |
| `PROP-HANDBAG-001` | Handbag | Receives watch; carried after duty |
| `PROP-PHONE-001` | Smartphone | Sunset photo, 11:59 clock, midnight and email |
| `PROP-SKETCHBOOK-001` | Sketchbook | Same cover and page orientation; moon drawing |
| `PROP-PENCIL-001` | Drawing pencils | Same set and placement beside sketchbook |
| `PROP-BOOK-PATHER-PANCHALI-001` | `পথের পাঁচালী` | Preserve exact Bengali title and cover design |
| `PROP-HEADPHONES-001` | Headphones | Temporary pre-sleep use only |
| `PROP-SOFA-001` | Balcony sofa | Reuse same sofa design and position |
| `PROP-SIDE-TABLE-001` | Wooden side table | Same shape, wood tone and position |
| `PROP-LANTERN-001` | Warm decorative lamp | Same design and warm pool of light |
| `PROP-PLANTS-001` | Balcony plants | Reuse species silhouettes, pots and placement |

## Environment pool

| ID | Location | Visual continuity |
|---|---|---|
| `ENV-HOSPITAL-CORRIDOR-001` | Hospital corridor | Cream/sage walls, wood handrails, left windows, waiting chairs, plants, far glass doors |
| `ENV-STAFF-ROOM-001` | Staff room | Apron folding and watch-to-handbag action |
| `ENV-WEST-BENGAL-STREET-001` | Street at sunset | Residential West Bengal lane, amber/rose/gold winter sunset |
| `ENV-HOME-001` | Home interior | Modest, warm, familiar layout |
| `ENV-KITCHEN-001` | Kitchen/dining | Simple Bengali meal, steam, warm practical lighting |
| `ENV-BEDROOM-001` | Bedroom | Same bed, window and bedside surface |
| `ENV-BALCONY-001` | Balcony | Sofa, wooden table, warm lantern, plants, railing, rooftops and lit windows |
| `ENV-NIGHT-SKY-001` | Night sky | Clear, stars, half moon; fireworks only after midnight |

## Effects pool

- `FX-MOON-HALF-001`: half-illuminated moon in both sky and sketchbook. A full moon in a reference image is overridden.
- `FX-WINTER-BREEZE-001`: approximately 16°C, subtle hair/pallu/leaf movement; no snow, frost, rain or heavy fog.
- `FX-SUNSET-001`: amber, burnt orange, rose and soft gold.
- `FX-FIREWORKS-001`: golden and soft-pink fireworks after midnight.
- `FX-EMAIL-NOTIFICATION-001`: immediate post-midnight email from founder@assayflux.com. Exact subject/body are stored in `asset-pool.json`.

## Before every shot: continuity check

1. Identify every visible asset by its stable ID.
2. Open the corresponding reference image(s) listed in `asset-pool.json`.
3. Confirm time-of-story costume and accessory state.
4. Confirm prop hand, location, orientation and prior-shot state.
5. Confirm geography, lighting direction, weather and screen direction.
6. Render using the same source artwork/model/prop asset.
7. Compare the result against the reference and adjacent shot before accepting it.
8. If no matching inspected reference exists, mark the asset pending instead of inventing details.

## Approval state

The character sheet, hospital corridor and balcony-night references were visually inspected directly. The sunset, dining/kitchen and bedroom roles were identified by the user; inspect those images directly before making precise visual-detail claims. The canonical model, palette, proportions, costume sheets and reusable rig still require production and user approval. This pool is a continuity contract, not a claim that every listed asset has already been drawn or rigged.


## Runtime integration and per-scene lookup

The canonical JSON is compiled into `Animation/HybridWeb/asset-pool.js` by `scripts/build-asset-pool-js.mjs`. The browser film loads this registry before `film.js`; each timeline scene resolves its costume, environment, props and applicable reference IDs through `SABNAM_ASSET_POOL.getShotAssets(sceneKey)`. Extend `shot_asset_map` when adding a new scene category. Do not create a shot-specific duplicate of a pooled asset.

GitHub Actions runs `scripts/validate-asset-pool.mjs` before rendering. It checks that all six reference files exist, every file is tracked as inspected or pending, and all scene mappings point to valid asset IDs. It does not falsely convert pending visual reviews into approvals.

### Reference review status

Three source images have documented visual inspections: the Sabnam character sheet, the hospital corridor reference and the balcony-night reference. Three remain pending: `Images.jpg`, `Images-3.png` and `Images-4.png`. These pending files must be opened before assigning them a visual role or approving an asset derived from them.
