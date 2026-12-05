const input = require('fs').readFileSync(0, 'utf8');
const toks = [...input.matchAll(/\[([^\]]+)\]/g)].map(m => m[1]);

function makeOp(t) {
  if (/^\d+$/.test(t)) return v => (v === 0 ? Number(t) : Number(String(v) + t));
  if (t[0] === '*') { const a = Number(t.slice(1)); return v => v * a; }
  if (t[0] === '/') { const a = Number(t.slice(1)); return v => Math.floor(v / a); }
  if (t.includes('->')) {
    const [a, b] = t.split('->');
    return v => Number(String(v).split(a).join(b));
  }
  if (t === 'oct') return v => Number(v.toString(8));
  if (t === 'bksp') return v => { const s = String(v); return s.length > 1 ? Number(s.slice(0, -1)) : 0; };
  return v => v;
}
const ops = toks.map(makeOp);

// Part 1
let seen1 = new Set([0]);
let frontier = [0];
for (let d = 0; d < 3; d++) {
  const next = [];
  for (const v of frontier) {
    for (const op of ops) {
      const r = op(v);
      if (!seen1.has(r)) { seen1.add(r); next.push(r); }
    }
  }
  frontier = next;
}
let s1 = 0;
for (const v of seen1) s1 += v;

// Part 2
const seen2 = new Set([0]);
const stack = [0];
while (stack.length) {
  const v = stack.pop();
  for (const op of ops) {
    const r = op(v);
    if (r > 9999 || !Number.isFinite(r)) continue;
    if (!seen2.has(r)) { seen2.add(r); stack.push(r); }
  }
}
let s2 = 0;
for (const v of seen2) s2 += v;

console.log(String(s1));
console.log(String(s2));
