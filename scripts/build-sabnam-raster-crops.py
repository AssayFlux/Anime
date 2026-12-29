from pathlib import Path
from PIL import Image

SOURCE = Path("Production/CharacterDesign/References/Sabnam-Model-Sheet.png")
OUT = Path("Production/CharacterDesign/MasterLibrary/raster")
OUT.mkdir(parents=True, exist_ok=True)

with Image.open(SOURCE) as source:
    image = source.convert("RGBA")
    if image.size != (1536, 1024):
        raise SystemExit(f"Unexpected model-sheet dimensions {image.size}; refusing guessed crops.")
    # Each rectangle isolates an actual panel in the user-supplied model sheet.
    crops = {
        "01-front-full-body.png": (0, 36, 232, 1020),
        "02-side-full-body.png": (232, 36, 420, 1020),
        "03-rear-full-body.png": (420, 36, 584, 1020),
        "04-neutral-face.png": (585, 0, 855, 342),
        "05-smiling-face.png": (855, 0, 1115, 342),
        "06-thoughtful-face.png": (1115, 0, 1385, 342),
        "07-surprised-face.png": (585, 345, 855, 657),
        "08-looking-down.png": (855, 345, 1115, 657),
        "09-headphones.png": (1115, 345, 1385, 657),
        "10-eyes-wide.png": (585, 657, 855, 1024),
        "11-writing-glasses.png": (855, 657, 1115, 1024),
        "12-looking-upward.png": (1115, 657, 1385, 1024),
    }
    for filename, box in crops.items():
        image.crop(box).save(OUT / filename, format="PNG", optimize=True)
        with Image.open(OUT / filename) as check:
            check.verify()
        print(f"CREATED {OUT / filename} {box}")
print(f"PASS: {len(crops)} real PNG crops created from {SOURCE}.")
