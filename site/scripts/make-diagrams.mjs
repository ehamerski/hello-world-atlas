// site/scripts/make-diagrams.mjs - writes the two diagrams of the home page
// to docs/images/ (committed, so GitHub shows them too).
//
// WHAT: docs/images/implementation-steps.svg (the scripts of one
//   implementation) and docs/images/site-build.svg (how the site is built).
// WHY: the boxes below name real files and scripts of this repository;
//   `node site/scripts/make-diagrams.mjs --check` fails when the SVG files
//   differ from what this file produces, and when a named file is gone.
// HOW:
//   node site/scripts/make-diagrams.mjs           # write both files
//   node site/scripts/make-diagrams.mjs --check   # compare, write nothing

import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { flowDiagram } from './svg-art.mjs';

const ROOT = path.dirname(path.dirname(path.dirname(fileURLToPath(import.meta.url))));
const OUT = path.join(ROOT, 'docs', 'images');
const CHECK = process.argv.includes('--check');

const diagrams = {
  'implementation-steps.svg': {
    // Files each box names; --check fails when one is missing.
    files: ['languages/python/cli/install.sh', 'languages/c/cli/build.sh', 'languages/python/cli/run.sh', 'scripts/verify-all.sh'],
    svg: flowDiagram({
      title: 'The scripts of one implementation',
      desc: 'Four boxes in a row joined by arrows: install.sh checks the tools, build.sh compiles the program (compiled languages only), run.sh runs it, and run.sh --verify runs it once and exits, which scripts/verify-all.sh calls.',
      nodes: [
        { id: 'install', col: 0, row: 0, title: 'install.sh', lines: ['checks the tools;', 'asks before installing'] },
        { id: 'build', col: 1, row: 0, title: 'build.sh', lines: ['compiles the program', '(compiled languages only)'], dashed: true },
        { id: 'run', col: 2, row: 0, title: 'run.sh', lines: ['runs the program and', 'explains each step'] },
        { id: 'verify', col: 2, row: 1, title: 'run.sh --verify', lines: ['runs once, then exits;', 'prints Hello, World!'] },
        { id: 'all', col: 1, row: 1, title: 'verify-all.sh', lines: ['calls every step above', 'for every implementation'] },
      ],
      arrows: [
        { from: 'install', to: 'build' },
        { from: 'build', to: 'run' },
        { from: 'run', to: 'verify', label: 'with --verify' },
        { from: 'verify', to: 'all', label: 'checks output' },
      ],
    }),
  },
  'site-build.svg': {
    files: ['languages/python/meta.yml', 'scripts/gen-readme.py', 'site/scripts/generate.mjs', 'scripts/package-downloads.sh', 'scripts/build-site.sh'],
    svg: flowDiagram({
      title: 'How the website is built from the repository',
      desc: 'Left to right: the Markdown files and meta.yml files of the repository feed two steps. generate.mjs writes the page files, and astro build turns them into the site in site/dist. package-downloads.sh packs one ZIP file for each implementation. build-site.sh runs these steps in order.',
      nodes: [
        { id: 'src', col: 0, row: 0, title: 'README.md + meta.yml', lines: ['in languages/ and docs/', 'the only place to edit'] },
        { id: 'gen', col: 1, row: 0, title: 'generate.mjs', lines: ['writes the page files', '(not committed)'] },
        { id: 'astro', col: 2, row: 0, title: 'astro build', lines: ['renders every page', 'into site/dist/'] },
        { id: 'zip', col: 1, row: 1, title: 'package-downloads.sh', lines: ['one ZIP per', 'implementation'] },
        { id: 'site', col: 2, row: 1, title: 'the website', lines: ['pages and downloads', 'checked by build-site.sh'] },
      ],
      arrows: [
        { from: 'src', to: 'gen' },
        { from: 'gen', to: 'astro' },
        { from: 'src', to: 'zip' },
        { from: 'astro', to: 'site' },
        { from: 'zip', to: 'site' },
      ],
    }),
  },
};

let stale = false;
for (const [name, { files, svg }] of Object.entries(diagrams)) {
  for (const f of files) if (!fs.existsSync(path.join(ROOT, f))) { console.error(`${name}: ${f} no longer exists`); stale = true; }
  const dest = path.join(OUT, name);
  if (CHECK) {
    if (!fs.existsSync(dest) || fs.readFileSync(dest, 'utf8') !== svg) { console.error(`${name} is out of date; run make-diagrams.mjs`); stale = true; }
  } else {
    fs.mkdirSync(OUT, { recursive: true });
    fs.writeFileSync(dest, svg);
    console.log(`wrote ${path.relative(ROOT, dest)}`);
  }
}
process.exit(stale ? 1 : 0);
