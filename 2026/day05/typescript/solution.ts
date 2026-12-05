import { readFileSync } from 'node:fs';

const input = readFileSync(0, 'utf8');
const buttons: string[] = [];
for (const m of input.matchAll(/\[([^\]]+)\]/g)) buttons.push(m[1].trim());

function apply(b: string, v: bigint): bigint | null {
  const s = v.toString();
  if (b === 'oct') return BigInt('0o' + v.toString(8) === '' ? 0 : v.toString(8) ? BigInt(v.toString(8)) : 0n);
  if (b === 'bksp') return s.length <= 1 ? 0n : BigInt(s.slice(0, -1));
  if (b.includes('->')) {
    const [a, c] = b.split('->');
    return BigInt(s.split(a).join(c));
  }
  if (b[0] === '*') return v * BigInt(b.slice(1));
  if (b[0] === '/') {
    const d = BigInt(b.slice(1));
    if (d === 0n) return null;
    return v / d;
  }
  if (v === 0n) return BigInt(b);
  return BigInt(s + b);
}

function run(maxDepth: number, limit: bigint | null): bigint {
  const seen = new Set<bigint>([0n]);
  let frontier: bigint[] = [0n];
  for (let d = 0; d < maxDepth && frontier.length > 0; d++) {
    const next: bigint[] = [];
    for (const v of frontier) {
      for (const b of buttons) {
        const r = apply(b, v);
        if (r === null) continue;
        if (limit !== null && r > limit) continue;
        if (!seen.has(r)) {
          seen.add(r);
          next.push(r);
        }
      }
    }
    frontier = next;
  }
  let sum = 0n;
  for (const v of seen) sum += v;
  return sum;
}

console.log(run(3, null).toString());
console.log(run(Infinity, 9999n).toString());
