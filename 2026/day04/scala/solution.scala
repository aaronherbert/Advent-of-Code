object Solution {
  def minP(s: String): Int = {
    val n = s.length
    if (n == 0) return 0
    var p = 1
    while (p < n) {
      val arr = new Array[Char](p)
      var ok = true
      var i = 0
      var j = 0
      while (ok && i < n) {
        val c = s.charAt(i)
        if (c != '?') {
          val a = arr(j)
          if (a == 0) arr(j) = c
          else if (a != c) ok = false
        }
        i += 1
        j += 1
        if (j == p) j = 0
      }
      if (ok) return p
      p += 1
    }
    n
  }

  def main(args: Array[String]): Unit = {
    val lines = scala.io.Source.stdin.mkString.split("\n").map(_.trim).filter(_.nonEmpty)
    val p1 = lines.map(l => minP(l).toLong).sum
    val p2 = minP(lines.mkString)
    println(p1)
    println(p2)
  }
}
