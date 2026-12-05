fun apply(v: Long, b: String): Long {
    return when {
        b == "oct" -> java.lang.Long.toString(v, 8).toLong()
        b == "bksp" -> v / 10
        b.contains("->") -> {
            val p = b.split("->")
            v.toString().replace(p[0], p[1]).toLong()
        }
        b.startsWith("*") -> v * b.substring(1).toLong()
        b.startsWith("/") -> v / b.substring(1).toLong()
        else -> if (v == 0L) b.toLong() else (v.toString() + b).toLong()
    }
}

fun main() {
    val text = System.`in`.bufferedReader().readText()
    val buttons = Regex("\\[([^\\]]*)\\]").findAll(text).map { it.groupValues[1].trim() }.toList()

    var all = HashSet<Long>()
    all.add(0L)
    repeat(3) {
        val next = HashSet<Long>(all)
        for (v in all) for (b in buttons) next.add(apply(v, b))
        all = next
    }
    println(all.sum())

    val seen = BooleanArray(10000)
    seen[0] = true
    val stack = ArrayDeque<Int>()
    stack.add(0)
    while (stack.isNotEmpty()) {
        val v = stack.removeLast()
        for (b in buttons) {
            val r = apply(v.toLong(), b)
            if (r in 0..9999 && !seen[r.toInt()]) {
                seen[r.toInt()] = true
                stack.add(r.toInt())
            }
        }
    }
    var s = 0L
    for (i in 0 until 10000) if (seen[i]) s += i
    println(s)
}
