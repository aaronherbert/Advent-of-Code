fun minP(s: String): Int {
    val n = s.length
    if (n == 0) return 0
    val stamp = IntArray(n + 1)
    val ch = CharArray(n + 1)
    for (p in 1..n) {
        var ok = true
        for (i in 0 until n) {
            val c = s[i]
            if (c == '?') continue
            val r = i % p
            if (stamp[r] != p) {
                stamp[r] = p
                ch[r] = c
            } else if (ch[r] != c) {
                ok = false
                break
            }
        }
        if (ok) return p
    }
    return n
}

fun main() {
    val lines = System.`in`.bufferedReader().readText().split("\n").map { it.trim() }.filter { it.isNotEmpty() }
    var total = 0L
    for (l in lines) total += minP(l)
    println(total)
    println(minP(lines.joinToString("")))
}
