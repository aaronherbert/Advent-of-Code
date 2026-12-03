fun main() {
    val lines = System.`in`.bufferedReader().readLines().filter { it.isNotEmpty() }
    val h = lines.size
    val w = lines.maxOf { it.length }
    val g = Array(h) { r -> BooleanArray(w) { c -> c < lines[r].length && lines[r][c] == '#' } }
    var p1 = 0L
    var p2 = 0L
    val m = maxOf(h, w)
    for (r in 0 until h) {
        for (c in 0 until w) {
            if (!g[r][c]) continue
            for (a in 1 until m) {
                for (b in 0 until m) {
                    val r2 = r + a
                    val c2 = c + b
                    if (r2 >= h || c2 >= w) break
                    if (!g[r2][c2]) continue
                    val r3 = r2 - b
                    val c3 = c2 + a
                    val r4 = r - b
                    val c4 = c + a
                    if (r3 < 0 || r3 >= h || c3 >= w || r4 < 0 || r4 >= h || c4 >= w) continue
                    if (g[r3][c3] && g[r4][c4]) {
                        p2++
                        if (b == 0) p1++
                    }
                }
            }
        }
    }
    println(p1)
    println(p2)
}
