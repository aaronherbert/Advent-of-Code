const lines = require('fs').readFileSync(0, 'utf8').split('\n').map(l => l.trim()).filter(l => l.length);

function minPeriod(s) {
  const n = s.length;
  const a = new Uint8Array(n);
  for (let i = 0; i < n; i++) {
    const c = s.charCodeAt(i);
    a[i] = c === 63 ? 0 : c;
  }
  const slot = new Uint8Array(n + 1);
  for (let p = 1; p < n; p++) {
    slot.fill(0, 0, p);
    let ok = true;
    let r = 0;
    for (let i = 0; i < n; i++) {
      const c = a[i];
      if (c !== 0) {
        const v = slot[r];
        if (v === 0) slot[r] = c;
        else if (v !== c) { ok = false; break; }
      }
      if (++r === p) r = 0;
    }
    if (ok) return p;
  }
  return Math.max(n, 1);
}

let total = 0;
for (const l of lines) total += minPeriod(l);
console.log(String(total));
console.log(String(minPeriod(lines.join(''))));
