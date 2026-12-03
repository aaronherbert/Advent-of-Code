var grid: [[UInt8]] = []
while let line = readLine(strippingNewline: true) {
    let t = line.utf8.filter { $0 == 35 || $0 == 46 }
    if t.isEmpty { continue }
    grid.append(t)
}
let h = grid.count
let w = grid.map { $0.count }.max() ?? 0
var g = [Bool](repeating: false, count: max(1, h * w))
var xs: [Int] = []
var ys: [Int] = []
for y in 0..<h {
    for x in 0..<grid[y].count where grid[y][x] == 35 {
        g[y * w + x] = true
        xs.append(x)
        ys.append(y)
    }
}
let n = xs.count
var total = 0
var axis = 0
g.withUnsafeBufferPointer { gp in
    for i in 0..<n {
        let xi = xs[i], yi = ys[i]
        for j in 0..<n where j != i {
            let dx = xs[j] - xi
            let dy = ys[j] - yi
            let x3 = xs[j] - dy, y3 = ys[j] + dx
            let x4 = xi - dy, y4 = yi + dx
            if x3 < 0 || x3 >= w || x4 < 0 || x4 >= w || y3 < 0 || y3 >= h || y4 < 0 || y4 >= h { continue }
            if gp[y3 * w + x3] && gp[y4 * w + x4] {
                total += 1
                if dx == 0 || dy == 0 { axis += 1 }
            }
        }
    }
}
print(axis / 4)
print(total / 4)
