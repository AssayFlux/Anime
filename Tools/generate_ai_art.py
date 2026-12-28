#!/usr/bin/env python3
"""Generate the first approved-reference-matched anime art pass with Replicate FLUX Kontext Pro."""
import json, os, sys, time, urllib.request, urllib.error
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REF = "https://raw.githubusercontent.com/AssayFlux/Anime/main/Production/CharacterDesign/References/file_000000002edc9211b4126dd4381d0375.png"
MODEL = "https://api.replicate.com/v1/models/black-forest-labs/flux-kontext-pro/predictions"
STYLE = ("High-end Japanese 2D anime feature-film illustration, delicate confident hand-inked linework, "
         "subtle painterly cel shading, carefully rendered fabric and hair, expressive natural anatomy, "
         "cinematic composition, refined warm/cool lighting. Match the supplied Sabnam reference image; "
         "do not redesign her face, large rounded translucent glasses, jet-black mid-back wavy hair, "
         "or proportions. No text, watermark, collage borders, extra fingers, or generic character redesign. ")
JOBS = [
("Animation/GodotProject/assets/characters/sabnam/model_front.png", "3:2", "Create a clean full-body FRONT character model reference of Sabnam standing neutrally, feet visible, hands relaxed and clearly visible. Preserve the reference identity exactly. Her canonical everyday appearance includes large clear-frame glasses, long black hair and beautiful bangles on BOTH wrists. Plain light neutral studio background; accurate anatomy and elegant natural proportions."),
("Animation/GodotProject/assets/characters/sabnam/model_three_quarter.png", "3:2", "Create a full-body THREE-QUARTER view model reference of the exact same Sabnam from the reference. Keep her face, glasses, hair silhouette, height and proportions identical. Neutral standing pose, both hands and both wrists visible with bangles. Plain light neutral background."),
("Animation/GodotProject/assets/characters/sabnam/model_profile.png", "3:2", "Create a full-body SIDE PROFILE model reference of the exact same Sabnam. Preserve her identity and glasses, long black hair, body proportions and both-wrist bangles. Neutral pose, plain light neutral background."),
("Animation/GodotProject/assets/characters/sabnam/model_rear.png", "3:2", "Create a full-body REAR VIEW model reference of the exact same Sabnam, showing the natural length and shape of her long black hair and saree drape. Preserve body proportions and both-wrist bangles. Plain light neutral background."),
("Animation/GodotProject/assets/characters/sabnam/expressions.png", "3:2", "Create a polished expression reference atlas for this exact Sabnam: neutral, gentle smile, thoughtful, tired after nursing shift, sleepy, quietly surprised, and warm heartfelt smile. Seven distinct head-and-shoulders expressions in a clean evenly spaced grid, same face and clear-frame glasses in every panel, no labels or text."),
("Animation/GodotProject/assets/characters/sabnam/wardrobe_duty.png", "3:2", "Full-body costume reference of the exact Sabnam in her nursing duty outfit: white Bengali saree with elegant red patterned border, matching red blouse, white nursing apron, small ladies wristwatch and beautiful bangles on both wrists. No earrings, necklace or bindi. Keep her glasses and identity."),
("Animation/GodotProject/assets/characters/sabnam/wardrobe_home.png", "3:2", "Full-body costume reference of the exact Sabnam in simple modest comfortable home clothes suitable for resting at home. Keep beautiful bangles on both wrists, clear-frame glasses and her canonical hair/face. No earrings, necklace or bindi."),
("Animation/GodotProject/assets/characters/sabnam/wardrobe_balcony.png", "3:2", "Full-body elegant balcony New Year's Eve look for the exact Sabnam: light-maroon silk saree with intricate refined design, a blouse with a clearly distinct design from her red nursing blouse, traditional jhumka earrings, delicate thin chain with a small heart-shaped locket, small red bindi, beautiful bangles on both wrists, clear-frame glasses. No nursing apron or wristwatch."),
("Animation/GodotProject/assets/backgrounds/hospital.png", "16:9", "Painted empty West Bengal hospital corridor and staff room interior, quiet late-afternoon natural daylight, authentic Indian hospital details, cinematic layered background, no people, no readable text, no logos."),
("Animation/GodotProject/assets/backgrounds/sunset_street.png", "16:9", "Painted West Bengal town street at winter sunset on December 31, warm amber-pink sky, subtle Bengali urban details, calm evening atmosphere, cinematic anime feature-film background, no people, no text, no snow, no rain."),
("Animation/GodotProject/assets/backgrounds/home.png", "16:9", "Warm intimate modest Bengali home interior and bedroom at night, practical warm lamp light, tasteful lived-in details, cinematic Japanese anime painted background, no people, no text."),
("Animation/GodotProject/assets/backgrounds/balcony.png", "16:9", "Beautiful cozy West Bengal apartment balcony on clear winter New Year's Eve around 16 degrees Celsius: full bright moon in crisp deep-indigo sky, potted plants, small warm lamp, comfortable sofa and sketching corner, gentle breeze suggested by a few leaves, warm/cool cinematic contrast. No snow, frost, fog, rain, people or text."),
("Animation/GodotProject/assets/props/story_props.png", "16:9", "A carefully arranged anime film prop reference sheet on a clean neutral background: ladies handbag and small wristwatch, smartphone with a generic blank email notification screen, water glass, simple Bengali meal, sofa cushion, potted plants, warm table lamp, sketchbook, pencils and a Bengali book with no legible lettering. No people, no logos, no watermark.")
]

def request(url, method="GET", body=None, prefer=False):
    headers={"Authorization":"Bearer "+os.environ["REPLICATE_API_TOKEN"], "Content-Type":"application/json"}
    if prefer: headers["Prefer"]="wait=60"
    data=json.dumps(body).encode() if body is not None else None
    req=urllib.request.Request(url,data=data,headers=headers,method=method)
    with urllib.request.urlopen(req,timeout=180) as res: return json.loads(res.read())

def main():
    token=os.environ.get("REPLICATE_API_TOKEN")
    if not token:
        raise SystemExit("REPLICATE_API_TOKEN secret is missing. Add it in repository Settings > Secrets and variables > Actions.")
    done=[]
    for i,(relative,ratio,prompt) in enumerate(JOBS,1):
        print(f"[{i}/{len(JOBS)}] Generating {relative}",flush=True)
        prediction=request(MODEL,"POST",{"input":{"prompt":STYLE+prompt,"input_image":REF,"aspect_ratio":ratio,"output_format":"png","safety_tolerance":2}},True)
        for _ in range(90):
            status=prediction.get("status")
            if status in ("succeeded","failed","canceled"): break
            time.sleep(5)
            prediction=request(prediction["urls"]["get"])
        if prediction.get("status")!="succeeded":
            raise SystemExit(f"Generation failed for {relative}: {prediction.get('error') or prediction.get('status')}")
        output=prediction.get("output")
        if isinstance(output,list): output=output[0]
        if not output: raise SystemExit(f"No image URL returned for {relative}")
        req=urllib.request.Request(output)
        with urllib.request.urlopen(req,timeout=180) as res: blob=res.read()
        path=ROOT/relative
        path.parent.mkdir(parents=True,exist_ok=True)
        path.write_bytes(blob)
        done.append({"path":relative,"prediction_id":prediction.get("id"),"bytes":len(blob)})
        print(f"Saved {relative} ({len(blob)} bytes)",flush=True)
    report={"model":"black-forest-labs/flux-kontext-pro","reference":REF,"status":"generated_pending_human_review","assets":done}
    out=ROOT/"Production/AIArtGenerationReport.json"
    out.parent.mkdir(parents=True,exist_ok=True)
    out.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(f"Generated {len(done)} art files. Human review and approval are still required.")
if __name__=="__main__": main()
