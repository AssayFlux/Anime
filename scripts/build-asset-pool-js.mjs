import { readFile, writeFile } from 'node:fs/promises';
const pool = JSON.parse(await readFile('Production/AssetPool/asset-pool.json','utf8'));
const runtime = {
  ...pool,
  getShotAssets(sceneKey) {
    const entry = pool.shot_asset_map[sceneKey];
    if (!entry) throw new Error('No canonical asset mapping for scene: '+sceneKey);
    const find = (items,id) => items.find(item => item.id === id) || null;
    return {
      ...entry,
      character: find(pool.characters, 'CHR-SABNAM-001'),
      costumeAsset: find(pool.costumes, entry.costume),
      environmentAsset: find(pool.environments, entry.environment),
      propAssets: entry.props.map(id => find(pool.props,id) || find(pool.effects,id)).filter(Boolean),
      references: entry.reference_ids.map(id => pool.references.find(ref => ref.id === id)).filter(Boolean)
    };
  }
};
const source = '/* Generated from Production/AssetPool/asset-pool.json. Do not hand-edit. */\nwindow.SABNAM_ASSET_POOL = '+JSON.stringify(runtime)+';\n';
await writeFile('Animation/HybridWeb/asset-pool.js',source);
console.log('Generated runtime pool from canonical JSON.');
