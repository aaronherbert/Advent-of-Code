import { readFileSync } from 'node:fs';

const tokens = readFileSync(0, 'utf8').split(/\s+/).filter((s) => s.length > 0);
const counts = new Map<string, number>();
for (const t of tokens) counts.set(t, (counts.get(t) ?? 0) + 1);
const arr = [...counts.entries()].sort((a, b) => b[1] - a[1]);

function prod(items: [string, number][]): string {
  let p = 1n;
  for (const [k] of items) p *= BigInt(k);
  return p.toString();
}

console.log(prod(arr.slice(0, 3)));
console.log(prod(arr.slice(-3)));
