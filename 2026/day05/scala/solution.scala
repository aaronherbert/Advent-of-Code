object Solution {
  def main(args: Array[String]): Unit = {
    val in = scala.io.Source.stdin.mkString
    val btns = "\\[([^\\]]*)\\]".r.findAllMatchIn(in).map(_.group(1)).toList

    def apply(b: String, v: Long): Long = {
      if (b == "oct") java.lang.Long.parseLong(java.lang.Long.toOctalString(v))
      else if (b == "bksp") v / 10
      else if (b.contains("->")) {
        val i = b.indexOf("->")
        val a = b.substring(0, i)
        val c = b.substring(i + 2)
        java.lang.Long.parseLong(v.toString.replace(a, c))
      } else if (b.startsWith("*")) v * b.substring(1).toLong
      else if (b.startsWith("/")) v / b.substring(1).toLong
      else if (v == 0) b.toLong
      else java.lang.Long.parseLong(v.toString + b)
    }

    // Part 1
    var seen = Set(0L)
    var frontier = Set(0L)
    for (_ <- 1 to 3) {
      val next = for (v <- frontier; b <- btns) yield apply(b, v)
      seen ++= next
      frontier = next
    }
    val p1 = seen.sum

    // Part 2
    val vis = new Array[Boolean](10000)
    vis(0) = true
    val stack = scala.collection.mutable.Stack[Long](0L)
    while (stack.nonEmpty) {
      val v = stack.pop()
      for (b <- btns) {
        val n = apply(b, v)
        if (n >= 0 && n <= 9999 && !vis(n.toInt)) {
          vis(n.toInt) = true
          stack.push(n)
        }
      }
    }
    var p2 = 0L
    for (i <- 0 until 10000) if (vis(i)) p2 += i
    println(p1)
    println(p2)
  }
}
