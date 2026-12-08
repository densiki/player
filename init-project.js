const fs = require('fs');
const path = require('path');

const name = process.argv[2] || 'project';
for (const dir of ['src', 'tests', 'docs']) {
  fs.mkdirSync(path.join(name, dir), { recursive: true });
}
fs.writeFileSync(path.join(name, 'README.md'), `# ${name}\n`);
console.log(`Structure created: ${path.resolve(name)}`);
