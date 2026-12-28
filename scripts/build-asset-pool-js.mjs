import { readFile, writeFile } from 'node:fs/promises';
const pool = JSON.parse(await readFile('Production/AssetPool/asset-pool.json','utf8'));
const source = `/* Generated from Production/AssetPool/asset-pool.json. Do not hand-edit. */
window.SABNAM_ASSET_POOL = Object.assign(${JSON.stringify(pool)}, {
  getShotAssets: function(sceneKey, shotIndex) {
    const entry = this.shot_asset_map[sceneKey];
    if (!entry) throw new Error('No canonical asset mapping for scene: ' + sceneKey);
    const find = (items,id) => (items || []).find(item => item.id === id) || null;
    const costumeId = sceneKey === 'mirror' && Number.isInteger(shotIndex) && shotIndex < 34
      ? 'CST-HOME-001' : entry.costume;
    return {
      ...entry,
      costume: costumeId,
      character: find(this.characters, this.policy.canonical_character_id),
      costumeAsset: find(this.costumes, costumeId),
      environmentAsset: find(this.environments, entry.environment),
      propAssets: entry.props.map(id => find(this.props,id) || find(this.effects,id)).filter(Boolean),
      references: entry.reference_ids.map(id => find(this.references,id)).filter(Boolean)
    };
  }
});
`;
await writeFile('Animation/HybridWeb/asset-pool.js',source);
console.log('Generated browser registry from canonical pool ('+pool.characters.length+' character, '+pool.costumes.length+' costume states, '+pool.props.length+' props).');
