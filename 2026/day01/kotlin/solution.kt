fun main() {
    val text = System.`in`.bufferedReader().readText()
    val counts = HashMap<Long, Int>()
    for (tok in text.split(Regex("\\s+"))) {
        if (tok.isEmpty()) continue
        val v = tok.toLong()
        counts[v] = (counts[v] ?: 0) + 1
    }
    val sorted = counts.entries.sortedBy { it.value }
    val least = sorted.take(3).fold(1L) { a, e -> a * e.key }
    val most = sorted.takeLast(3).fold(1L) { a, e -> a * e.key }
    println(most)
    println(least)
}
