object Solution {
  def main(args: Array[String]): Unit = {
    val lines = scala.io.Source.stdin.mkString.split("\n").map(_.trim).filter(_.nonEmpty)
    val h = lines.length
    val w = lines.map(_.length).max
    val g = Array.ofDim[Boolean](h, w)
    for (y <- 0 until h; x <- 0 until lines(y).length) g(y)(x) = lines(y)(x) == '#'
    var p1 = 0L
    var p2 = 0L
    for (y <- 0 until h; x <- 0 until w if g(y)(x)) {
      var b = 0
      while (b <= x) {
        val amax = math.min(w - 1 - x, h - 1 - y - b)
        var a = 1
        while (a <= amax) {
          if (g(y + b)(x + a) && g(y + a)(x - b) && g(y + a + b)(x + a - b)) {
            p2 += 1
            if (b == 0) p1 += 1
          }
          a += 1
        }
        b += 1
      }
    }
    println(p1)
    println(p2)
  }
}
