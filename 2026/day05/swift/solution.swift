import Foundation

enum Btn {
    case app(String), mul(Int), div(Int), rep(String, String), oct, bksp
}

let data = String(decoding: FileHandle.standardInput.readDataToEndOfFile(), as: UTF8.self)
var btns: [Btn] = []
for raw in data.split(whereSeparator: { $0 == " " || $0 == "\n" || $0 == "\r" || $0 == "\t" }) {
    var t = String(raw)
    t = t.trimmingCharacters(in: CharacterSet(charactersIn: "[]"))
    if t.isEmpty { continue }
    if t == "oct" { btns.append(.oct) }
    else if t == "bksp" { btns.append(.bksp) }
    else if t.hasPrefix("*"), let a = Int(t.dropFirst()) { btns.append(.mul(a)) }
    else if t.hasPrefix("/"), let a = Int(t.dropFirst()) { btns.append(.div(a)) }
    else if let r = t.range(of: "->") {
        btns.append(.rep(String(t[t.startIndex..<r.lowerBound]), String(t[r.upperBound...])))
    } else if Int(t) != nil { btns.append(.app(t)) }
}

func apply(_ b: Btn, _ v: Int) -> Int {
    switch b {
    case .app(let a):
        if v == 0 { return Int(a) ?? 0 }
        return Int(String(v) + a) ?? Int.max
    case .mul(let a): return v * a
    case .div(let a): return a == 0 ? v : v / a
    case .rep(let a, let c):
        return Int(String(v).replacingOccurrences(of: a, with: c)) ?? Int.max
    case .oct: return Int(String(v, radix: 8)) ?? Int.max
    case .bksp: return v / 10
    }
}

// Part 1
var seen1: Set<Int> = [0]
var frontier: Set<Int> = [0]
for _ in 0..<3 {
    var next: Set<Int> = []
    for v in frontier {
        for b in btns {
            let r = apply(b, v)
            if r != Int.max { next.insert(r) }
        }
    }
    seen1.formUnion(next)
    frontier = next
}
print(seen1.reduce(0, +))

// Part 2
var seen2 = Set<Int>([0])
var stack = [0]
while let v = stack.popLast() {
    for b in btns {
        var r = apply(b, v)
        if r > 9999 || r < 0 { r = v }
        if seen2.insert(r).inserted { stack.append(r) }
    }
}
print(seen2.reduce(0, +))
