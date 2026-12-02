import { readFileSync } from 'node:fs';

const s = readFileSync(0, 'utf8');
const order = 'roygbv';
const prog: number[] = [];
for (const ch of s) {
  const i = order.indexOf(ch);
  if (i >= 0) prog.push(i);
}

let pos = 0;
let total1 = 0;
const cnt = [0, 0, 0, 0, 0, 0];
for (const c of prog) {
  cnt[c]++;
  const d = ((c - pos + 5) % 6) + 1;
  total1 += d;
  pos = c;
}

let total2 = 0;
pos = 0;
for (let k = 0; k < prog.length; k++) {
  for (let d = 6; d >= 1; d--) {
    const c = (pos + d) % 6;
    if (cnt[c] > 0) {
      cnt[c]--;
      total2 += d;
      pos = c;
      break;
    }
  }
}

console.log(String(total1));
console.log(String(total2));
