const lines = require('fs').readFileSync(0, 'utf8').split('\n').map(s => s.trim()).filter(s => s.length);
const H = lines.length;
let W = 0;
for (const l of lines) W = Math.max(W, l.length);
const g = new Uint8Array(W * H);
const xs = [], ys = [];
for (let y = 0; y < H; y++) {
  for (let x = 0; x < lines[y].length; x++) {
    if (lines[y][x] === '#') {
      g[y * W + x] = 1;
      xs.push(x);
      ys.push(y);
    }
  }
}
const n = xs.length;
let all = 0, axis = 0;
for (let i = 0; i < n; i++) {
  const xi = xs[i], yi = ys[i];
  for (let j = 0; j < n; j++) {
    if (i === j) continue;
    const dx = xs[j] - xi, dy = ys[j] - yi;
    const cx = xs[j] - dy, cy = ys[j] + dx;
    if (cx < 0 || cx >= W || cy < 0 || cy >= H) continue;
    const ex = xi - dy, ey = yi + dx;
    if (ex < 0 || ex >= W || ey < 0 || ey >= H) continue;
    if (g[cy * W + cx] && g[ey * W + ex]) {
      all++;
      if (dx === 0 || dy === 0) axis++;
    }
  }
}
console.log(String(axis / 4));
console.log(String(all / 4));
