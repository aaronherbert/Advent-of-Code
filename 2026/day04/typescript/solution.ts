import { readFileSync } from 'node:fs';

function minPeriod(s: string): number {
  const n = s.length;
  const codes = new Uint8Array(n);
  for (let i = 0; i < n; i++) codes[i] = s.charCodeAt(i);
  const arr = new Uint8Array(n + 1);
  const Q = 63;
  for (let p = 1; p < n; p++) {
    arr.fill(0, 0, p);
    let ok = true;
    let j = 0;
    for (let i = 0; i < n; i++) {
      const c = codes[i];
      if (c !== Q) {
        const a = arr[j];
        if (a === 0) arr[j] = c;
        else if (a !== c) {
          ok = false;
          break;
        }
      }
      j++;
      if (j === p) j = 0;
    }
    if (ok) return p;
  }
  return Math.max(n, 1);
}

const lines = readFileSync(0, 'utf8')
  .split('\n')
  .map((l) => l.trim())
  .filter((l) => l.length > 0);

let total = 0;
for (const l of lines) total += minPeriod(l);
console.log(String(total));
console.log(String(minPeriod(lines.join(''))));
