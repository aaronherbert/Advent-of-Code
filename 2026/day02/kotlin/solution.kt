fun main() {
    val s = System.`in`.bufferedReader().readText().filter { it in "roygbv" }
    val order = "roygbv"
    // Part 1
    var pos = 0
    var total = 0L
    val counts = IntArray(6)
    for (ch in s) {
        val c = order.indexOf(ch)
        counts[c]++
        var d = ((c - pos) % 6 + 6) % 6
        if (d == 0) d = 6
        total += d
        pos = c
    }
    println(total)
    // Part 2: greedy
    pos = 0
    total = 0L
    for (i in s.indices) {
        var bestD = 0
        var bestC = -1
        for (c in 0 until 6) {
            if (counts[c] == 0) continue
            var d = ((c - pos) % 6 + 6) % 6
            if (d == 0) d = 6
            if (d > bestD) { bestD = d; bestC = c }
        }
        counts[bestC]--
        total += bestD
        pos = bestC
    }
    println(total)
}
