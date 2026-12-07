// site/scripts/capture-cli-output.mjs - run every command-line implementation
// and save what ./run.sh prints in site/data/cli-output.json.
//
// WHAT: for every folder languages/<lang>/cli/ it runs build.sh (when the
//   folder has one) and then run.sh, and stores the text run.sh wrote
//   (standard output and standard error, in the order they came).
// WHY: the terminal images on the site (cli-image.mjs) must show what the
//   program really prints, not text typed by hand. generate.mjs reads this
//   file, so building the site needs no toolchain; only refreshing the
//   capture does, like site/data/facts.json.
// HOW:
//   node site/scripts/capture-cli-output.mjs                 # every cli folder
//   node site/scripts/capture-cli-output.mjs --only go,c     # some languages
//   node site/scripts/capture-cli-output.mjs --check         # fail when a cli
//       folder has no capture, or its capture lacks the greeting; runs nothing
// A folder whose toolchain is missing is saved with "error" and no output;
// install the toolchain (its install.sh) and capture it again.

import { spawnSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { GREETING } from './source-code.mjs';

const SITE = path.dirname(path.dirname(fileURLToPath(import.meta.url)));
const ROOT = path.dirname(SITE);
const OUT = path.join(SITE, 'data', 'cli-output.json');
const TIMEOUT_MS = 600_000;

const args = process.argv.slice(2);
const CHECK = args.includes('--check');
const onlyAt = args.indexOf('--only');
const ONLY = onlyAt >= 0 ? new Set((args[onlyAt + 1] || '').split(',').filter(Boolean)) : null;

const folders = fs.readdirSync(path.join(ROOT, 'languages'), { withFileTypes: true })
  .filter((d) => d.isDirectory())
  .map((d) => `${d.name}/cli`)
  .filter((id) => fs.existsSync(path.join(ROOT, 'languages', id, 'run.sh')))
  .sort();

const saved = fs.existsSync(OUT) ? JSON.parse(fs.readFileSync(OUT, 'utf8')) : { impls: {} };

if (CHECK) {
  const bad = [];
  for (const id of folders) {
    const e = saved.impls[id];
    if (!e || !e.output || !e.output.includes(GREETING)) bad.push(id);
  }
  for (const id of Object.keys(saved.impls)) if (!folders.includes(id)) bad.push(`${id} (folder is gone)`);
  if (bad.length) {
    console.error(`cli-output.json is out of date for: ${bad.join(', ')}`);
    process.exit(1);
  }
  console.log(`cli-output.json holds the output of ${folders.length} cli implementations.`);
  process.exit(0);
}

// Colors and the "run it from any folder" noise are removed: the image
// shows plain text, as a terminal with no color support would.
const plain = (s) => s.replace(/\x1b\[[0-9;]*m/g, '').replace(/\r\n/g, '\n').replace(/^\n+/, '').replace(/\s+$/, '');

function sh(dir, script) {
  // stdout and stderr go to one pipe (2>&1) so the order is the real one.
  const r = spawnSync('/bin/sh', ['-c', `./${script} 2>&1`], {
    cwd: dir, encoding: 'utf8', timeout: TIMEOUT_MS, maxBuffer: 16 << 20,
    env: { ...process.env, TF_NONINTERACTIVE: '1', NO_COLOR: '1' },
  });
  return { ok: r.status === 0, text: plain(r.stdout || '') };
}

for (const id of folders) {
  if (ONLY && !ONLY.has(id) && !ONLY.has(id.split('/')[0])) continue;
  const dir = path.join(ROOT, 'languages', id);
  console.log(`capture ${id}`);
  if (fs.existsSync(path.join(dir, 'build.sh'))) {
    const b = sh(dir, 'build.sh');
    if (!b.ok) { saved.impls[id] = { error: 'build.sh failed', output: null }; continue; }
  }
  const r = sh(dir, 'run.sh');
  saved.impls[id] = r.ok && r.text.includes(GREETING)
    ? { output: r.text }
    : { error: 'run.sh failed or did not print the greeting', output: null };
}

for (const id of Object.keys(saved.impls)) if (!folders.includes(id)) delete saved.impls[id];
saved.capturedOn = new Date().toISOString().slice(0, 10);
saved.impls = Object.fromEntries(Object.entries(saved.impls).sort(([a], [b]) => a.localeCompare(b)));
fs.writeFileSync(OUT, JSON.stringify(saved, null, 2) + '\n');
const failed = Object.entries(saved.impls).filter(([, e]) => !e.output).map(([id]) => id);
console.log(failed.length ? `no output for: ${failed.join(', ')}` : 'all captured');
