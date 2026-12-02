import Foundation

let data = FileHandle.standardInput.readDataToEndOfFile()
let order: [UInt8] = Array("roygbv".utf8)
var prog: [Int] = []
prog.reserveCapacity(data.count)
for b in data {
    if let i = order.firstIndex(of: b) { prog.append(i) }
}

func dist(_ from: Int, _ to: Int) -> Int {
    return ((to - from - 1 + 12) % 6) + 1
}

var pos = 0
var total1 = 0
var counts = [Int](repeating: 0, count: 6)
for c in prog {
    total1 += dist(pos, c)
    pos = c
    counts[c] += 1
}

var total2 = 0
pos = 0
for _ in 0..<prog.count {
    var best = -1
    var bestD = 0
    for c in 0..<6 where counts[c] > 0 {
        let d = dist(pos, c)
        if d > bestD { bestD = d; best = c }
    }
    counts[best] -= 1
    total2 += bestD
    pos = best
}

print(total1)
print(total2)
