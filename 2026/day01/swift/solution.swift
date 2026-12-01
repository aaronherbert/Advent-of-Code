import Foundation

var counts: [Int: Int] = [:]
while let line = readLine(strippingNewline: true) {
    let t = line.trimmingCharacters(in: .whitespaces)
    if t.isEmpty { continue }
    if let v = Int(t) { counts[v, default: 0] += 1 }
}
let items = counts.sorted { a, b in
    a.value != b.value ? a.value > b.value : a.key > b.key
}
var p1 = 1
for i in 0..<min(3, items.count) { p1 *= items[i].key }
var p2 = 1
for i in 0..<min(3, items.count) { p2 *= items[items.count - 1 - i].key }
print(p1)
print(p2)
