// site/scripts/svg-art.mjs - draws the SVG images of the site as text.
//
// WHAT: two pure functions that return SVG source:
//   - terminalImage(): what a program printed, in a dark terminal window;
//   - flowDiagram(): boxes and arrows laid out on a grid.
// WHY: the images are generated so they cannot drift from the facts they
//   show: the terminal text is the captured output of run.sh
//   (capture-cli-output.mjs), and the diagrams come from the lists in
//   make-diagrams.mjs. Nothing is drawn by hand.
// ACCESSIBILITY: every SVG has a <title> and a <desc>, role="img" and
//   aria-labelledby, so it has a name when it is opened on its own. On a
//   page the Markdown alt text is the name; a diagram's long description
//   is written next to it in the page text (W3C WAI, "Complex images",
//   updated 2026-04-08: short alt text plus a long description on the
//   page). Text and background colors have a contrast ratio of at least
//   4.5:1 (WCAG 2.2, success criterion 1.4.3).
// Colors are fixed (not CSS variables) so the image looks the same in light
// and dark site themes and on GitHub.

const esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');

const MONO = "ui-monospace, 'SFMono-Regular', Menlo, Consolas, 'Liberation Mono', monospace";
const SANS = "system-ui, -apple-system, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif";

// Split one line into rows of at most `cols` characters. A continuation
// row keeps the indentation of the line, so wrapped explanations stay
// readable. Breaks at a space when there is one.
export function wrapLine(line, cols) {
  if (line.length <= cols) return [line];
  const indent = line.match(/^\s*/)[0];
  const rows = [];
  let rest = line;
  while (rest.length > cols) {
    let cut = rest.lastIndexOf(' ', cols);
    if (cut <= indent.length) cut = cols;
    rows.push(rest.slice(0, cut));
    rest = indent + rest.slice(cut).trimStart();
  }
  rows.push(rest);
  return rows;
}

// terminalImage({ title, command, output, desc })
//   title:   window title and the SVG <title>
//   command: the command typed after the prompt, e.g. "./run.sh"
//   output:  the text the command printed
//   desc:    the SVG <desc> (a sentence for a reader who cannot see it)
export function terminalImage({ title, command, output, desc }) {
  const COLS = 78;
  const CW = 8.4;       // width of one character at 14px in a monospace font
  const LH = 20;        // line height
  const PAD = 18;
  const BAR = 34;       // title bar height
  const raw = [`$ ${command}`, ...output.split('\n')];
  const rows = raw.flatMap((l, i) => wrapLine(l, COLS).map((text, j) => ({ text, first: j === 0, src: l, i })));
  const width = Math.ceil(Math.max(420, Math.max(...rows.map((r) => r.text.length)) * CW + PAD * 2));
  const height = BAR + PAD + rows.length * LH + PAD;
  const id = 'img-' + title.replace(/[^a-z0-9]+/gi, '-').toLowerCase();

  const body = rows.map((r, k) => {
    const y = BAR + PAD + (k + 1) * LH - 6;
    let fill = '#e8e8ea';
    let weight = 'normal';
    const src = r.src;
    if (r.i === 0) { fill = '#e8e8ea'; weight = 'bold'; }
    else if (src.startsWith('==>')) { fill = '#8ab4f8'; weight = 'bold'; }
    else if (/^\s+WHY:/.test(src) || (!r.first && /^\s+/.test(r.text) && /WHY:/.test(src))) fill = '#b4b8c0';
    else if (src.includes('Hello, World')) { fill = '#9be3a4'; weight = 'bold'; }
    // xml:space keeps leading spaces (the indentation of explanations).
    return `<text x="${PAD}" y="${y}" fill="${fill}" font-weight="${weight}" xml:space="preserve">${esc(r.text)}</text>`;
  }).join('\n  ');

  return `<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}" role="img" aria-labelledby="${id}-t ${id}-d" font-family="${MONO}" font-size="14">
  <title id="${id}-t">${esc(title)}</title>
  <desc id="${id}-d">${esc(desc)}</desc>
  <rect width="${width}" height="${height}" rx="8" fill="#1e1f26"/>
  <path d="M0 8a8 8 0 0 1 8-8h${width - 16}a8 8 0 0 1 8 8v${BAR - 8}H0z" fill="#2c2e38"/>
  <circle cx="18" cy="17" r="5" fill="#ff6b6b"/><circle cx="36" cy="17" r="5" fill="#ffd166"/><circle cx="54" cy="17" r="5" fill="#6bd68a"/>
  <text x="${width / 2}" y="22" text-anchor="middle" fill="#c9ccd4" font-family="${SANS}" font-size="12">${esc(title)}</text>
  ${body}
</svg>
`;
}

// flowDiagram({ title, desc, nodes, arrows })
//   nodes:  [{ id, col, row, title, lines: [..], dashed? }]  (grid positions)
//   arrows: [{ from, to, label? }]
// Boxes are 210 x 92 on a 320 x 140 grid. An arrow joins the nearest sides
// of its two boxes: sideways when they share a row, downwards when they
// share a column, and an elbow otherwise.
export function flowDiagram({ title, desc, nodes, arrows }) {
  const W = 210, H = 92, GX = 320, GY = 140, M = 24;
  const cols = Math.max(...nodes.map((n) => n.col)) + 1;
  const rowsN = Math.max(...nodes.map((n) => n.row)) + 1;
  const width = M * 2 + (cols - 1) * GX + W;
  const height = M * 2 + (rowsN - 1) * GY + H;
  const at = (n) => ({ x: M + n.col * GX, y: M + n.row * GY });
  const byId = Object.fromEntries(nodes.map((n) => [n.id, n]));
  const id = 'diagram-' + title.replace(/[^a-z0-9]+/gi, '-').toLowerCase().slice(0, 40);

  const boxes = nodes.map((n) => {
    const { x, y } = at(n);
    const lines = n.lines.map((l, k) => `<text x="${x + W / 2}" y="${y + 52 + k * 17}" text-anchor="middle" font-size="13" fill="#3a3f4b">${esc(l)}</text>`).join('');
    return `<g><rect x="${x}" y="${y}" width="${W}" height="${H}" rx="8" fill="#ffffff" stroke="#3b5bdb" stroke-width="2"${n.dashed ? ' stroke-dasharray="6 4"' : ''}/>`
      + `<text x="${x + W / 2}" y="${y + 30}" text-anchor="middle" font-size="15" font-weight="700" fill="#1b2a6b" font-family="${MONO}">${esc(n.title)}</text>${lines}</g>`;
  }).join('\n  ');

  const arrowSvg = arrows.map((a) => {
    const f = byId[a.from], t = byId[a.to];
    const p = at(f), q = at(t);
    let d, lx, ly;
    if (f.row === t.row) {
      const dir = t.col > f.col ? 1 : -1;
      const x1 = p.x + (dir > 0 ? W : 0), x2 = q.x + (dir > 0 ? 0 : W), y = p.y + H / 2;
      d = `M${x1} ${y}H${x2 - dir * 2}`; lx = (x1 + x2) / 2; ly = y - 8;
    } else if (f.col === t.col) {
      const x = p.x + W / 2, y1 = p.y + H, y2 = q.y - 2;
      d = `M${x} ${y1}V${y2}`; lx = x + 8; ly = (y1 + y2) / 2 + 4;
    } else {
      const x1 = p.x + W / 2, y1 = p.y + H, y2 = q.y + H / 2;
      const x2 = q.x + (q.x > p.x ? 0 : W);
      d = `M${x1} ${y1}V${y2}H${x2 - (q.x > p.x ? 2 : -2)}`; lx = x1 + 8; ly = (y1 + y2) / 2 + 4;
    }
    const label = a.label ? `<text x="${lx}" y="${ly}" font-size="12" fill="#3a3f4b"${f.row === t.row ? ' text-anchor="middle"' : ''}>${esc(a.label)}</text>` : '';
    return `<path d="${d}" fill="none" stroke="#3b5bdb" stroke-width="2" marker-end="url(#${id}-arrow)"/>${label}`;
  }).join('\n  ');

  return `<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}" role="img" aria-labelledby="${id}-t ${id}-d" font-family="${SANS}">
  <title id="${id}-t">${esc(title)}</title>
  <desc id="${id}-d">${esc(desc)}</desc>
  <defs><marker id="${id}-arrow" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="8" markerHeight="8" orient="auto"><path d="M0 0L10 5L0 10z" fill="#3b5bdb"/></marker></defs>
  <rect width="${width}" height="${height}" rx="8" fill="#f3f5fb"/>
  ${boxes}
  ${arrowSvg}
</svg>
`;
}
