# Sabnam — AF_CHARACTER_001 — Character Animation Library

## Global rules

Animation must use the same approved model and rig in every scene. Identity landmarks are locked; motion comes from articulated pose, facial controls, hair and cloth secondary motion, camera and lighting. Avoid uncontrolled generative redraws that change facial features frame to frame.

## Core motion groups

| Motion ID | Motion | Key considerations |
|---|---|---|
| ANI_IDLE | Standing or seated idle | Gentle breathing, occasional blink, minimal sway |
| ANI_WALK | Natural walk | Consistent stride, grounded feet, subtle arm swing |
| ANI_TURN | Head or body turn | Preserve glasses fit and facial landmarks through turn |
| ANI_LOOK_DOWN | Looking at sketchbook or hands | Eye and head movement coordinated |
| ANI_DRAW | Drawing | Fine wrist/finger motion; focused gaze |
| ANI_SIT | Sitting and settling | Plausible weight shift and cloth response |
| ANI_REST | Resting or sleeping | Calm breathing; relaxed facial muscles |
| ANI_WAKE | Waking gently | Slow eyelid opening, small head adjustment |
| ANI_GAZE_MOON | Looking toward moon | Quiet head tilt and eye direction |
| ANI_HAIR_CLIP | Gathering hair with clip | Preserve hairline, length and volume |
| ANI_GREET | New Year greeting | Gentle smile, small welcoming gesture |
| ANI_BLINK | Natural blink | Short, soft closure; no eye-shape redesign |

## Secondary motion

- Hair: restrained follow-through, gravity-aware settling, consistent mass and length.
- Saree: subtle delayed response to turns and walking; pallu and pleats remain attached.
- Earrings: small pendulum-like movement, not exaggerated swinging.
- Glasses: follow head transform rigidly; do not wobble independently.
- Bindi: fixed to the forehead surface.
- Breathing: subtle chest and shoulder movement.

## Technical guidance

Use a reusable rig with named controls and deterministic animation clips. Keep character artwork separable into face, eyes, brows, mouth, glasses, hair layers, torso, arms, hands, saree and accessory layers as the chosen rigging method requires. Avoid deforming identity-critical features. Validate loops for visible snapping and maintain frame-to-frame consistency.
