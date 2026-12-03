import { readFileSync } from 'node:fs';

const lines: string[] = readFileSync(0, 'utf8').split('\n').map((l) => l.trim()).filter((l) => l.length > 0);
const H = lines.length;
const W = lines.reduce((m, l) => Math.max(m, l.length), 0);
const g = new Uint8Array(W * H);
for (let y = 0; y < H; y++) {
  for (let x = 0; x < lines[y].length; x++) {
    if (lines[y][x] === '#') g[y * W + x] = 1;
  }
}

let p1 = 0;
let p2 = 0;
const maxS = Math.min(W, H) - 1;
for (let s = 1; s <= maxS; s++) {
  for (let y = 0; y + s < H; y++) {
    for (let x = 0; x + s < W; x++) {
      for (let a = 0; a < s; a++) {
        if (
          g[y * W + x + a] &&
          g[(y + a) * W + x + s] &&
          g[(y + s) * W + x + s - a] &&
          g[(y + s - a) * W + x]
        ) {
          p2++;
          if (a === 0) p1++;
        }
      }
    }
  }
}

console.log(String(p1));
console.log(String(p2));
