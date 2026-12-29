# Sabnam Character Master Library — Stage 1

**Art direction:** cinematic Japanese 2D anime  
**Detail target:** high  
**Character ID:** CHR-SABNAM-001  
**Stage:** 1 — foundational model library  
**Approval:** NOT APPROVED / visual prototype awaiting user review

## What has been created
- `01-model-turnaround.svg`: editable vector turnaround study with front, three-quarter, profile and rear views.
- `02-expression-atlas.svg`: six expression studies using the same face/glasses identity.
- `03-hands-accessories.svg`: hand and paired-bangle studies plus duty-watch reference.
- `character-master.json`: canonical identity anchors, asset IDs, wardrobe states and review gates.
- `README.md`: usage and revision rules.

The SVG is a first-pass vector construction/prototype, not a finished hand-painted feature-film model sheet. It is intentionally stored as editable artwork so its identity features can be refined without regenerating unrelated scenes. Do not treat this prototype as final-approved art.

## Canonical identity anchors
- Bengali woman, age 24, from West Bengal; approximately 160 cm, naturally slim adult proportions.
- Soft oval face, rounded cheeks, delicate jaw and nose.
- Expressive deep dark-brown eyes.
- Large rounded transparent-frame glasses; clear lenses. Glasses remain on except face-washing and sleep.
- Long, thick, jet-black, slightly wavy hair reaching mid-back; front softly swept/partly gathered at crown.
- One beautiful bangle on each wrist, never removed.
- No generic redesign, exaggerated anatomy, excessive makeup or face drift.

## Canonical costume states
1. Duty: white Bengali saree, red patterned border, matching red blouse, white nursing apron, small ladies' watch, glasses and both bangles. No bindi, earrings or necklace.
2. Staff room/departure: apron folded away; watch placed in handbag; duty saree remains; both bangles.
3. Home/sleep/waking: modest home clothing; both bangles; glasses except face-washing/sleep.
4. Balcony: light-maroon silk saree with intricate woven design and distinct matching blouse; jhumka earrings, thin heart locket chain, small red bindi, glasses and both bangles.

## Reference authority
Read `Production/CharacterDesign/CharacterBible.md`, `CharacterIdentity.json`, `CharacterOutfitSpecifications.md`, and `CharacterConsistencyRules.md` before editing.
Primary visual reference: `Production/CharacterDesign/References/Sabnam-Model-Sheet.png`.
The written identity constraints override any inconsistent reference panel. In particular, glasses must be present in all applicable views.

## Production rules
- Reuse `CHR-SABNAM-001`; never create a scene-specific alternate Sabnam.
- Keep master art separate from costume overlays and scene lighting.
- Build expression, hair, hand and costume sheets from the approved base model.
- Record every approved revision in the manifest.
- A generated/rendered file is not user-approved merely because it exists.

## Next work
1. Compare the prototype to the supplied character sheet at full resolution.
2. Correct facial proportions and silhouette against the source.
3. Build clean front/side/back full-body sheets and 3/4 head views.
4. Build expression atlas, hand atlas, glasses/hair details and costume overlays.
5. Add separated transparent layers and rig anchors.
6. Present a review sheet; only lock the model after user approval.
