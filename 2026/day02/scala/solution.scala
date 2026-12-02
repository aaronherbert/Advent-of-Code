object Solution {
  def main(args: Array[String]): Unit = {
    val s = scala.io.Source.stdin.mkString.filter(c => "roygbv".indexOf(c) >= 0)
    val idx = s.map(c => "roygbv".indexOf(c))
    def dist(cur: Int, t: Int): Int = {
      val d = ((t - cur) % 6 + 6) % 6
      if (d == 0) 6 else d
    }
    var cur = 0
    var total = 0L
    for (t <- idx) {
      total += dist(cur, t)
      cur = t
    }
    val cnt = new Array[Int](6)
    for (t <- idx) cnt(t) += 1
    cur = 0
    var total2 = 0L
    for (_ <- idx.indices) {
      var best = -1
      var bd = 0
      for (t <- 0 until 6) {
        if (cnt(t) > 0) {
          val d = dist(cur, t)
          if (d > bd) { bd = d; best = t }
        }
      }
      cnt(best) -= 1
      total2 += bd
      cur = best
    }
    println(total)
    println(total2)
  }
}
