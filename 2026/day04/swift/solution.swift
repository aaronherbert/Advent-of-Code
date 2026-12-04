var lines: [[UInt8]] = []
while let l = readLine(strippingNewline: true) {
    let b = Array(l.utf8).filter { $0 != 13 && $0 != 32 }
    if !b.isEmpty { lines.append(b) }
}

func minPeriod(_ s: [UInt8]) -> Int {
    let n = s.count
    if n == 0 { return 0 }
    var arr = [UInt8](repeating: 0, count: n)
    let q = UInt8(ascii: "?")
    for p in 1...n {
        for k in 0..<p { arr[k] = 0 }
        var ok = true
        var r = 0
        for i in 0..<n {
            let c = s[i]
            if c != q {
                let a = arr[r]
                if a == 0 { arr[r] = c }
                else if a != c { ok = false; break }
            }
            r += 1
            if r == p { r = 0 }
        }
        if ok { return p }
    }
    return n
}

var total = 0
for l in lines { total += minPeriod(l) }
print(total)
print(minPeriod(lines.flatMap { $0 }))
