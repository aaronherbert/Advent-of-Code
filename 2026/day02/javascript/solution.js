const s = require('fs').readFileSync(0, 'utf8');
const order = "roygbv";
const prog = [];
for (const ch of s) {
  const i = order.indexOf(ch);
  if (i >= 0) prog.push(i);
}
const dist = (p, c) => ((c - p + 5) % 6) + 1;

let pos = 0, total = 0;
for (const c of prog) {
  total += dist(pos, c);
  pos = c;
}

const cnt = new Array(6).fill(0);
for (const c of prog) cnt[c]++;
pos = 0;
let total2 = 0;
for (let k = 0; k < prog.length; k++) {
  let best = -1, bd = 0;
  for (let c = 0; c < 6; c++) {
    if (cnt[c] > 0) {
      const d = dist(pos, c);
      if (d > bd) { bd = d; best = c; }
    }
  }
  cnt[best]--;
  total2 += bd;
  pos = best;
}
console.log(String(total));
console.log(String(total2));
