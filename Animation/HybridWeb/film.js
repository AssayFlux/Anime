const FPS=60,W=1920,H=1080;
const S=[
["Hospital at winter's end",6,"hospital"],
["The last quiet corridor",6,"hospital"],
["Sabnam checks a patient's blanket",6,"hospital"],
["A reassuring, gentle smile",6,"hospital"],
["The final chart and a careful hand",6,"hospital"],
["She removes her apron before entering the staff room",6,"hospital"],
["She carries it inside and folds it neatly",6,"staff"],
["The small watch goes into her handbag",6,"staff"],
["Her bangles catch the corridor light",6,"staff"],
["A final look back at the hospital",6,"street"],
["Stepping into the winter evening",6,"sunset"],
["West Bengal beneath a golden sky",6,"sunset"],
["A quiet street glowing at dusk",6,"sunset"],
["Her hair moves in the cool breeze",6,"sunset"],
["She pauses to photograph the sunset",6,"sunset"],
["A peaceful walk through familiar lanes",6,"sunset"],
["Home: a familiar light in the window",6,"home"],
["She sets down her handbag",6,"home"],
["Changing into comfortable home clothes",6,"home"],
["A quiet moment at the washbasin",6,"bathroom"],
["Glasses safely set aside for washing",6,"bathroom"],
["She puts her glasses back on",6,"bathroom"],
["Preparing a simple Bengali meal",6,"kitchen"],
["Steam rises from the warm food",6,"kitchen"],
["A peaceful dinner in her own company",6,"dining"],
["The bedroom grows quiet",6,"bedroom"],
["She places her glasses safely beside the bed",6,"bedroom"],
["Bangles glimmer as she settles down",6,"bedroom"],
["Her eyes close; the evening fades",6,"bedroom"],
["Night deepens beyond the window",6,"bedroom"],
["A gentle awakening",6,"bedroom"],
["She sits up and immediately wears her glasses",6,"bedroom"],
["She smooths her long black hair",6,"mirror"],
["The maroon silk saree, ready for the evening",6,"mirror"],
["Jhumkas and the little heart locket",6,"mirror"],
["A small red bindi; one last mirror glance",6,"mirror"],
["The balcony door opens to the winter night",6,"balcony"],
["Her little world: plants, lamp, sofa and books",6,"balcony"],
["A clear sky and a half-illuminated moon",6,"sky"],
["She settles with her Bengali book and sketchbook",6,"balcony"],
["A quiet look toward the half moon",6,"balcony"],
["Pencil, paper, and a remembered moon",6,"drawing"],
["She sketches the half moon carefully",6,"drawing"],
["The drawing beside the real half moon",6,"drawing"],
["11:59 PM — 31 December 2026",6,"phone"],
["The final seconds: 11:59:57, :58, :59",6,"midnight"],
["12:00 AM — 1 January 2027; fireworks bloom",6,"midnight"],
["A new message from founder@assayflux.com",6,"phone"],
["She reads her New Year wish and smiles",6,"email"],
["Fireworks shimmer in her glasses; the story fades",6,"balcony"]
];
let starts=[],sum=0;S.forEach(s=>{starts.push(sum);sum+=s[1]*FPS});if(sum!==18000)throw Error("Timeline must total 300 seconds (05:00)");
const C=document.querySelector("#stage"),X=C.getContext("2d"),$=id=>document.getElementById(id);let idx=0,playing=false,raf=0;
const P={hospital:["#dce8e9","#a6c2c7","#617e8a"],staff:["#d9e4e2","#a6b9b8","#647b80"],street:["#e7c39b","#bd9580","#566177"],sunset:["#efb47b","#c57e7b","#414b69"],home:["#ead4bb","#c18e78","#5f5268"],bathroom:["#dce9e3","#a5c0b8","#526d70"],kitchen:["#e8cfad","#b98b68","#66544c"],dining:["#edcfaa","#a77b62","#564b50"],bedroom:["#d7bdba","#817c91","#30374f"],mirror:["#e5c6b8","#a16d7d","#3b344f"],balcony:["#d8a08c","#716b83","#17243b"],sky:["#263755","#182641","#0a1428"],drawing:["#293750","#17263d","#0a1428"],phone:["#202b45","#111a2d","#090f1c"],midnight:["#1b2945","#111c32","#070d19"],email:["#26334b","#18243b","#0c1424"],portrait:["#26334b","#17243a","#0b1324"],title:["#17233b","#0c1425","#060a13"]};
function rect(x,y,w,h,r,c){X.fillStyle=c;X.beginPath();X.roundRect(x,y,w,h,r);X.fill()}function txt(t,x,y,z,c="#f7e8d7",a="left",f="Georgia"){X.fillStyle=c;X.font=z+"px "+f;X.textAlign=a;X.fillText(t,x,y)}
function stars(){for(let i=0;i<110;i++){X.fillStyle="rgba(255,245,220,"+(.25+(i%7)/10)+")";X.beginPath();X.arc((i*197+146)%W,(i*83+31)%570,i%9===0?3:1.5,0,7);X.fill()}}
function moon(){const cx=1490,cy=220,r=83;X.fillStyle="#172642";X.beginPath();X.arc(cx,cy,r,0,Math.PI*2);X.fill();X.save();X.beginPath();X.rect(cx-r,cy-r,r,2*r);X.clip();X.fillStyle="#f4e5bd";X.beginPath();X.arc(cx,cy,r,0,Math.PI*2);X.fill();X.restore()}
function plant(x,y,k=1){X.save();X.translate(x,y);X.scale(k,k);X.strokeStyle="#58765f";X.lineWidth=9;X.beginPath();X.moveTo(0,0);X.lineTo(0,-180);X.stroke();for(let i=0;i<8;i++){X.fillStyle=i%2?"#527c62":"#789477";X.beginPath();X.ellipse(i%2?35:-35,-25-i*19,22,50,i%2?-.7:.7,0,7);X.fill()}X.fillStyle="#9d715d";X.fillRect(-43,0,86,70);X.restore()}
const REF_IMAGES={
 hospital:"../../Production/CharacterDesign/References/Hospital-Corridor.jpg",
 sunset:"../../Production/CharacterDesign/References/Sunset-Homecoming.jpg",
 dining:"../../Production/CharacterDesign/References/Dining-Kitchen.png",
 bedroom:"../../Production/CharacterDesign/References/Sabnam-Bedroom.png",
 balcony:"../../Production/CharacterDesign/References/Balcony-Night.jpg"
};
const referenceArt={};
window.SABNAM_REFERENCES_READY=Promise.all(Object.entries(REF_IMAGES).map(([key,src])=>new Promise(resolve=>{
 const img=new Image();img.onload=()=>{referenceArt[key]=img;if(frameCursor===0)drawFrame(frameCursor);resolve(key)};
 img.onerror=()=>resolve(null);img.src=src;
})));
function paintReference(key){
 const img=referenceArt[key];if(!img)return false;
 const scale=Math.max(W/img.width,H/img.height),sw=W/scale,sh=H/scale;
 const sx=(img.width-sw)/2,sy=(img.height-sh)/2;
 X.drawImage(img,sx,sy,sw,sh,0,0,W,H);
 X.fillStyle=key==="balcony"?"rgba(9,18,39,.28)":key==="sunset"?"rgba(174,87,65,.12)":"rgba(18,28,39,.12)";
 X.fillRect(0,0,W,H);return true;
}
function bg(k){let g=X.createLinearGradient(0,0,0,H),p=P[k]||P.balcony;g.addColorStop(0,p[0]);g.addColorStop(.58,p[1]);g.addColorStop(1,p[2]);X.fillStyle=g;X.fillRect(0,0,W,H);
const refKey=({hospital:"hospital",sunset:"sunset",dining:"dining",bedroom:"bedroom",balcony:"balcony",drawing:"balcony",sky:"balcony",phone:"balcony",midnight:"balcony",email:"balcony"}[k]);
if(refKey)paintReference(refKey);
if(["sky","balcony","drawing","phone","midnight","email","portrait","title","bedroom"].includes(k)){stars();if(["sky","balcony","drawing","midnight","portrait"].includes(k))moon()}
if(["hospital","staff"].includes(k)){for(let i=0;i<7;i++){let x=i*300;rect(x+25,120,220,550,8,"#eaf1ee");rect(x+45,145,180,500,5,"#c6d9dc");X.fillStyle="#a9c5ca";X.fillRect(x+135,0,12,H)}X.fillStyle="#f8f4e8";X.fillRect(0,770,W,310);txt("HOSPITAL",70,90,28,"#66808a","left","Arial")}
if(["street","sunset"].includes(k)){for(let i=0;i<8;i++){let x=i*270-30,h=230+(i%3)*90;X.fillStyle="#465365";X.fillRect(x,690-h,210,h);for(let j=0;j<6;j++){X.fillStyle="#eacb9c";X.fillRect(x+25+j%3*58,720-h+Math.floor(j/3)*65,25,34)}}X.fillStyle="#343d4a";X.fillRect(0,810,W,270)}
if(["home","bathroom","kitchen","dining","bedroom","mirror"].includes(k)){X.fillStyle="#b78f78";X.fillRect(0,800,W,280);rect(100,110,510,500,8,"#ead9c3");rect(120,130,470,450,5,"#8c6c65");if(k==="bedroom"){rect(850,650,800,250,40,"#8d7082");rect(920,600,330,130,35,"#e7d3c9")}if(k==="kitchen")rect(900,550,760,240,18,"#806653");if(k==="mirror")rect(1270,100,360,600,170,"#caa995")}
if(["balcony","drawing"].includes(k)){X.fillStyle="#253448";X.fillRect(0,690,W,390);for(let i=0;i<8;i++){X.fillStyle="#344b56";X.fillRect(i*260,580+i%3*35,170,330)}X.fillStyle="#c18c69";X.fillRect(0,880,W,200);plant(250,800,.9);plant(1660,790,1.1);rect(640,700,600,190,36,"#806477");rect(700,650,470,90,25,"#a88991");rect(1280,800,280,35,10,"#986d59")}}
function girl(k,t){let home=["home","bathroom","kitchen","dining","bedroom"].includes(k),duty=["hospital","staff","street","sunset"].includes(k),saree=home?"#b9a18e":duty?"#eee8df":"#873f61",border=duty?"#a92f42":"#d5a0ad";X.save();X.translate(k==="sunset"?980:960,875+Math.sin(t*2)*5);
X.fillStyle="#10111b";X.beginPath();X.ellipse(0,-530,160,220,0,0,7);X.fill();X.fillRect(-115,-500,230,330);
X.fillStyle=saree;X.beginPath();X.moveTo(-105,-390);X.quadraticCurveTo(-190,-270,-175,0);X.lineTo(180,0);X.quadraticCurveTo(180,-250,95,-390);X.closePath();X.fill();
X.fillStyle=border;X.beginPath();X.moveTo(55,-390);X.quadraticCurveTo(175,-260,125,-10);X.lineTo(65,-10);X.quadraticCurveTo(110,-250,5,-350);X.closePath();X.fill();
X.fillStyle=home?"#796b68":duty?"#a52f43":"#73384f";X.fillRect(-95,-405,190,95);rect(-43,-460,86,100,28,"#e9b89e");
X.fillStyle="#edc2a9";X.beginPath();X.ellipse(0,-565,111,139,0,0,7);X.fill();X.fillStyle="#10111a";X.beginPath();X.ellipse(0,-650,122,82,0,Math.PI,7);X.fill();X.fillRect(-112,-645,27,165);X.fillRect(85,-650,30,170);
X.fillStyle="#38262a";X.beginPath();X.ellipse(-43,-565,13,19,0,0,7);X.ellipse(43,-565,13,19,0,0,7);X.fill();X.fillStyle="#fff";X.beginPath();X.arc(-47,-572,4,0,7);X.arc(39,-572,4,0,7);X.fill();X.strokeStyle="#b87970";X.lineWidth=4;X.beginPath();X.moveTo(0,-550);X.lineTo(-4,-530);X.stroke();X.beginPath();X.arc(0,-515,22,.15,Math.PI-.15);X.stroke();
// Consistent layered arm silhouettes and visible wrists/hands.
X.strokeStyle=home?"#edc2a9":"#e8bda6";X.lineCap="round";X.lineWidth=43;
X.beginPath();X.moveTo(-88,-385);X.quadraticCurveTo(-190,-300,-145,-135);X.stroke();
X.beginPath();X.moveTo(88,-385);X.quadraticCurveTo(190,-300,145,-135);X.stroke();
X.fillStyle="#edc2a9";X.beginPath();X.ellipse(-145,-112,27,42,-.2,0,7);X.ellipse(145,-112,27,42,.2,0,7);X.fill();
// The same gold bangle pair remains on both wrists in every shot.
for(const side of [-1,1]){X.strokeStyle="#e5bd70";X.lineWidth=10;X.beginPath();X.ellipse(side*145,-145,25,11,0,0,7);X.stroke();X.strokeStyle="#fff0c5";X.lineWidth=3;X.beginPath();X.ellipse(side*145,-145,25,11,0,0,7);X.stroke()}
if(duty&&idx<=7){X.fillStyle="#e8d5ae";X.beginPath();X.roundRect(-177,-173,34,27,7);X.fill();X.strokeStyle="#887a68";X.lineWidth=3;X.strokeRect(-177,-173,34,27)}
if(duty&&idx<=4){X.fillStyle="#f7f5ec";X.beginPath();X.moveTo(-92,-395);X.lineTo(92,-395);X.lineTo(78,-180);X.lineTo(-78,-180);X.closePath();X.fill();X.strokeStyle="#c8b9a6";X.lineWidth=4;X.stroke()}
X.strokeStyle="#dce7e8";X.lineWidth=6;X.beginPath();X.roundRect(-91,-590,83,61,22);X.roundRect(8,-590,83,61,22);X.moveTo(-8,-562);X.lineTo(8,-562);X.stroke();
for(let side of [-1,1])for(let j=0;j<3;j++){X.fillStyle="#d7a94f";X.beginPath();X.ellipse(side*145,-90+j*13,23,9,0,0,7);X.fill()}
if(!home&&!duty){X.fillStyle="#d6a0a0";X.beginPath();X.arc(0,-690,13,0,7);X.fill();X.strokeStyle="#e9d5ba";X.lineWidth=5;X.beginPath();X.arc(0,-390,28,0,7);X.stroke();X.fillStyle="#e6c5a0";X.beginPath();X.arc(0,-360,9,0,7);X.fill()}
if((k==="hospital"&&idx<=4)||(k==="staff"&&idx===6)){X.fillStyle="#f5f5ed";X.fillRect(-100,-330,200,170);X.strokeStyle="#b12e40";X.lineWidth=13;X.strokeRect(-100,-330,200,170)}X.restore()}
function overlay(k,t){if(k==="phone"){
rect(710,170,500,740,55,"#10131b");rect(735,200,450,680,35,"#dbe4e7");
if(idx===44){txt("11:59 PM",960,440,65,"#1c2937","center","Arial");txt("31 December 2026",960,510,30,"#394b5b","center","Arial")}
else if(idx===47){txt("New email",780,340,36,"#1c2937","left","Arial");txt("founder@assayflux.com",780,405,24,"#394b5b","left","Arial");txt("Happy New Year, Sabnam!",780,475,28,"#1c2937","left","Arial");txt("Just now",780,535,22,"#657586","left","Arial")}
}
if(k==="midnight"){
if(idx===45){txt(t<.34?"11:59:57":t<.67?"11:59:58":"11:59:59",960,450,82,"#ffe8c1","center","Arial");txt("31 DECEMBER 2026",960,520,30,"#e7d9c3","center","Arial")}
else{txt("12:00 AM",960,420,82,"#ffe8c1","center","Arial");txt("1 JANUARY 2027",960,485,32,"#e7d9c3","center","Arial");
for(let i=0;i<65;i++){X.fillStyle=i%2?"#f2b6a8":"#f5d58c";X.beginPath();X.arc((i*137+Math.floor(t*900))%W,(i*83+Math.floor(t*500))%620,5+i%7,0,7);X.fill()}
if(t>=0){rect(570,650,780,90,16,"rgba(245,239,229,.94)");txt("New email · founder@assayflux.com",610,708,28,"#29384a","left","Arial")}
}
}
if(k==="email"){rect(520,180,880,700,24,"#f3eee7");txt("New message",590,250,35,"#4c5362","left","Arial");txt("From: founder@assayflux.com",590,330,28,"#273448","left","Arial");txt("Subject: Happy New Year, Sabnam!",590,390,28,"#273448","left","Arial");txt("Sabnam, Happy New Year!",590,500,32,"#28374a","left","Arial");txt("May this year bring you happiness,",590,560,27,"#28374a","left","Arial");txt("courage, and beautiful growth.",590,610,27,"#28374a","left","Arial");txt("Wishing you a wonderful year ahead.",590,660,27,"#28374a","left","Arial")}
if(k==="drawing"){rect(1260,610,370,230,8,"#e8d7bb");X.strokeStyle="#514d57";X.lineWidth=6;X.beginPath();X.arc(1445,725,65,Math.PI*.55,Math.PI*1.48);X.stroke()}
if(k==="title"){for(let i=0;i<42;i++){X.fillStyle=i%2?"rgba(242,182,168,.82)":"rgba(245,213,140,.82)";X.beginPath();X.arc((i*173+70)%W,(i*97+35)%590,4+i%6,0,7);X.fill()}X.fillStyle="rgba(5,9,18,.48)";X.fillRect(0,0,W,H);txt("THE QUEEN OF HER OWN QUIET LITTLE WORLD",960,390,66,"#f6dfc1","center");txt("HAPPY NEW YEAR 2027",960,490,43,"#e8b7b6","center");txt("Some people don't need to conquer the world to be extraordinary.",960,650,27,"#f2e7da","center");txt("They only need to make their little corner of it beautiful.",960,695,27,"#f2e7da","center")}}

const TOTAL_FRAMES=18000,SHOT_FRAMES=360;
let frameCursor=0,lastUiShot=-1,exporting=false;
function timecode(frame){const seconds=Math.floor(frame/FPS);return String(Math.floor(seconds/60)).padStart(2,"0")+":"+String(seconds%60).padStart(2,"0")}
function drawFrame(globalFrame){
  if(!window.SABNAM_ASSET_POOL) throw new Error("Canonical Sabnam asset pool was not loaded.");
  const frame=Math.max(0,Math.min(TOTAL_FRAMES-1,Math.floor(globalFrame)));
  idx=Math.min(S.length-1,Math.floor(frame/SHOT_FRAMES));
  const localFrame=frame-starts[idx],shot=S[idx],t=localFrame/SHOT_FRAMES;
  const assetBundle=window.SABNAM_ASSET_POOL.getShotAssets(shot[2],idx);
  const pendingRefs=(window.SABNAM_ASSET_POOL.pending_references||[]).length;
  const assetStatus=$("assetPoolStatus");
  if(assetStatus) assetStatus.textContent="Scene assets: "+assetBundle.costumeAsset.name+" · "+assetBundle.environmentAsset.name+" · "+assetBundle.propAssets.length+" pooled props/effects · references: "+assetBundle.references.length+" linked; "+pendingRefs+" source images still awaiting visual review.";
  bg(shot[2]);
  if(!["sky","phone","midnight","email","title"].includes(shot[2]))girl(shot[2],t);
  if(idx===49)overlay("title",t);else overlay(shot[2],t);
  X.fillStyle="rgba(8,12,20,.55)";X.fillRect(55,925,950,90);
  txt("SHOT "+String(idx+1).padStart(2,"0")+" / 50 · "+shot[0],85,982,32,"#f5e8d8","left","Arial");
  frameCursor=frame;
  if(idx!==lastUiShot){lastUiShot=idx;ui()}
  $("clock").textContent=timecode(frame)+" / 05:00";
}
function ui(){
  document.querySelectorAll(".shot").forEach((b,i)=>b.classList.toggle("active",i===idx));
  $("status").textContent=exporting?"RECORDING ONE MASTER FILM":("SHOT "+String(idx+1).padStart(2,"0")+" OF 50 · ONE FILM");
  $("clock").textContent=timecode(frameCursor)+" / 05:00";
}
function seekShot(i){
  playing=false;cancelAnimationFrame(raf);stopOriginalScore();
  idx=Math.max(0,Math.min(49,i));lastUiShot=-1;
  drawFrame(starts[idx]);
}
function play(){
  if(playing||exporting)return;
  emailChimePlayed=false;startOriginalScore();
  if(frameCursor>=TOTAL_FRAMES-1){frameCursor=0}
  playing=true;
  const baseFrame=frameCursor,started=performance.now();
  function step(now){
    if(!playing)return;
    const frame=baseFrame+Math.floor((now-started)*FPS/1000);
    if(frame>=TOTAL_FRAMES){playing=false;stopOriginalScore();drawFrame(TOTAL_FRAMES-1);$("status").textContent="FILM PREVIEW COMPLETE · 05:00";return}
    drawFrame(frame);if(frame>=16560&&!emailChimePlayed){playEmailChime();emailChimePlayed=true}raf=requestAnimationFrame(step);
  }
  raf=requestAnimationFrame(step);
}
function blobDownload(blob,name){
  const a=document.createElement("a"),url=URL.createObjectURL(blob);
  a.href=url;a.download=name;document.body.appendChild(a);a.click();a.remove();
  setTimeout(()=>URL.revokeObjectURL(url),10000);
}
let audioContext=null,audioBus=null,audioTimer=null,audioStep=0,audioStarted=false,emailChimePlayed=false;
function startOriginalScore(streamDestination=null){
 if(!audioContext){audioContext=new (window.AudioContext||window.webkitAudioContext)();audioBus=audioContext.createGain();audioBus.gain.value=.055;audioBus.connect(audioContext.destination)}
 if(audioContext.state==="suspended")audioContext.resume();
 if(streamDestination){const track=audioContext.createMediaStreamDestination();audioBus.connect(track);streamDestination.addTrack(track.stream.getAudioTracks()[0])}
 if(audioTimer)clearInterval(audioTimer);
 const chords=[[196,246.94,293.66],[174.61,220,261.63],[146.83,185,220],[164.81,207.65,246.94]];
 audioStep=0;
 const playTone=(freq,when,duration,volume=.12,wave="sine")=>{const osc=audioContext.createOscillator(),gain=audioContext.createGain();osc.type=wave;osc.frequency.setValueAtTime(freq,when);gain.gain.setValueAtTime(.0001,when);gain.gain.linearRampToValueAtTime(volume,when+.8);gain.gain.exponentialRampToValueAtTime(.0001,when+duration);osc.connect(gain);gain.connect(audioBus);osc.start(when);osc.stop(when+duration+.05)};
 const tick=()=>{const now=audioContext.currentTime,chord=chords[Math.floor(audioStep/4)%chords.length],note=chord[audioStep%3];playTone(note,now,3.5,.055,"sine");if(audioStep%4===0)playTone(chord[0]/2,now,4,.035,"triangle");audioStep++};
 tick();audioTimer=setInterval(tick,3000);audioStarted=true;
}
function stopOriginalScore(){if(audioTimer){clearInterval(audioTimer);audioTimer=null}audioStarted=false}
function playEmailChime(){if(!audioContext)return;const now=audioContext.currentTime;[659.25,880].forEach((f,i)=>{const osc=audioContext.createOscillator(),gain=audioContext.createGain();osc.type="sine";osc.frequency.value=f;gain.gain.setValueAtTime(.0001,now+i*.19);gain.gain.linearRampToValueAtTime(.11,now+i*.19+.025);gain.gain.exponentialRampToValueAtTime(.0001,now+i*.19+.75);osc.connect(gain);gain.connect(audioBus);osc.start(now+i*.19);osc.stop(now+i*.19+.8)})}
async function exportFilm(){
  if(exporting)return;
  if(!("MediaRecorder" in window)||!C.captureStream){alert("This browser does not support browser-native video recording.");return}
  playing=false;cancelAnimationFrame(raf);exporting=true;frameCursor=0;lastUiShot=-1;drawFrame(0);ui();
  const stream=C.captureStream(FPS);
  startOriginalScore(stream);
  const candidates=["video/webm;codecs=vp9","video/webm;codecs=vp8","video/webm","video/mp4"];
  const mime=candidates.find(type=>MediaRecorder.isTypeSupported(type));
  if(!mime){stream.getTracks().forEach(track=>track.stop());exporting=false;ui();alert("This browser does not expose a supported video recording format.");return}
  const recorder=new MediaRecorder(stream,{mimeType:mime,videoBitsPerSecond:12000000});
  const chunks=[];
  recorder.ondataavailable=e=>{if(e.data&&e.data.size)chunks.push(e.data)};
  const finished=new Promise(resolve=>{recorder.onstop=()=>resolve(new Blob(chunks,{type:recorder.mimeType||mime}))});
  recorder.start(1000);
  const started=performance.now();emailChimePlayed=false;
  function recordTick(now){
    const frame=Math.min(TOTAL_FRAMES-1,Math.floor((now-started)*FPS/1000));
    drawFrame(frame);
    if(frame>=16560&&!emailChimePlayed){playEmailChime();emailChimePlayed=true}
    if(frame>=TOTAL_FRAMES-1){setTimeout(()=>recorder.stop(),80);return}
    raf=requestAnimationFrame(recordTick);
  }
  raf=requestAnimationFrame(recordTick);
  const blob=await finished;
  stream.getTracks().forEach(track=>track.stop());
  exporting=false;stopOriginalScore();drawFrame(TOTAL_FRAMES-1);
  const isMp4=(blob.type||mime).includes("mp4");
  const filename="The_Queen_of_Her_Own_Quiet_Little_World_5min."+(isMp4?"mp4":"webm");
  blobDownload(blob,filename);
  $("status").textContent="ONE MASTER FILM EXPORTED";
  ui();
}
$("play").onclick=play;
$("pause").onclick=()=>{playing=false;cancelAnimationFrame(raf);stopOriginalScore()};
$("restart").onclick=()=>{playing=false;emailChimePlayed=false;cancelAnimationFrame(raf);lastUiShot=-1;drawFrame(0)};
$("exportFilm").onclick=exportFilm;
S.forEach((s,i)=>{
  const b=document.createElement("button");
  b.className="shot";
  b.innerHTML="<strong>SHOT "+String(i+1).padStart(2,"0")+" · 6 sec</strong><small>"+s[0]+"</small><em>"+timecode(starts[i])+" – "+timecode(starts[i]+SHOT_FRAMES)+"</em>";
  b.onclick=()=>seekShot(i);
  $("shots").appendChild(b);
});
drawFrame(0);
