// Builds web/icons.json from Material Design Icons (Pictogrammers, Apache 2.0).
// Usage: npm pack @mdi/js @mdi/svg, extract both, then:
//   node tools/build-icons.js <path to @mdi/svg/meta.json> <path to @mdi/js/mdi.js> web/icons.json
// Output: [[name, "search words", svgPathData24x24], ...]. Brand logos are left out (trademarks).
const fs = require('fs');
const [metaPath, jsPath, outPath] = process.argv.slice(2);
const meta = JSON.parse(fs.readFileSync(metaPath, 'utf8'));
const paths = {};
for (const m of fs.readFileSync(jsPath, 'utf8').matchAll(/export var (mdi\w+) = "([^"]+)"/g)) paths[m[1]] = m[2];
const camel = n => 'mdi' + n.split('-').map(w => w[0].toUpperCase() + w.slice(1)).join('');
const out = [];
for (const icon of meta) {
  if (icon.deprecated || (icon.tags || []).some(t => /brand|logo/i.test(t))) continue;
  const d = paths[camel(icon.name)];
  if (!d) continue;
  const words = [...(icon.aliases || []), ...(icon.tags || [])].join(' ').toLowerCase().replace(/[^a-z0-9 -]/g, ' ').replace(/\s+/g, ' ').trim();
  out.push([icon.name, words, d]);
}
fs.writeFileSync(outPath, '[\n' + out.map(r => JSON.stringify(r)).join(',\n') + '\n]\n');
console.log(out.length + ' icons, ' + Math.round(fs.statSync(outPath).size / 1024) + ' KB');
