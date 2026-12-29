import { access, readFile } from 'node:fs/promises';
const pool=JSON.parse(await readFile('Production/AssetPool/asset-pool.json','utf8'));
const ids=new Set();
for(const ref of pool.references){if(ids.has(ref.id))throw new Error('Duplicate reference id '+ref.id);ids.add(ref.id);await access(ref.path);}
for(const ref of pool.pending_references||[]){await access(ref.path);if(!String(ref.visual_review).includes('pending'))throw new Error('Pending reference state mismatch: '+ref.path);}
const required=['Sabnam-Model-Sheet.png','Hospital-Corridor.jpg','Balcony-Night.jpg','Sunset-Homecoming.jpg','Dining-Kitchen.png','Sabnam-Bedroom.png','Hospital Staff Room.png','hospital outside.png','Home-Approaching-Lane.png','home bathroom.png'];
for(const name of required){const path='Production/CharacterDesign/References/'+name;if(!pool.references.some(r=>r.path===path)&&!(pool.pending_references||[]).some(r=>r.path===path))throw new Error('Untracked reference image: '+path);}
if(pool.costumes.length!==1||pool.costumes[0].id!=='CST-SABNAM-WHITE-RED-001')throw new Error('Sabnam must have exactly one permanent white-and-red costume');
const costumeIds=new Set(pool.costumes.map(x=>x.id)),envIds=new Set(pool.environments.map(x=>x.id)),propIds=new Set(pool.props.map(x=>x.id)),fxIds=new Set(pool.effects.map(x=>x.id));
for(const [scene,bundle] of Object.entries(pool.shot_asset_map||{})){
 if(!costumeIds.has(bundle.costume))throw new Error(scene+': unknown costume '+bundle.costume);
 if(!envIds.has(bundle.environment))throw new Error(scene+': unknown environment '+bundle.environment);
 for(const id of bundle.props)if(!propIds.has(id)&&!fxIds.has(id))throw new Error(scene+': unknown prop/effect '+id);
 for(const id of bundle.reference_ids)if(!ids.has(id))throw new Error(scene+': unknown reference '+id);
}
console.log('PASS: '+pool.characters.length+' character(s), '+pool.costumes.length+' costumes, '+pool.props.length+' props, '+pool.environments.length+' environments, '+pool.effects.length+' effects.');
console.log('Reference registry: '+pool.references.length+' registered; '+(pool.pending_references||[]).length+' pending.');
for(const ref of pool.references)console.log((String(ref.visual_review).includes('pending')?'REGISTERED / PENDING QA ':'VISUALLY INSPECTED ')+ref.id+' -> '+ref.path);
for(const ref of pool.pending_references||[])console.log('PENDING VISUAL REVIEW -> '+ref.path+' ('+ref.reason+')');
console.log('A file-presence pass is not visual approval. Keep pending references pending until opened and recorded.');
