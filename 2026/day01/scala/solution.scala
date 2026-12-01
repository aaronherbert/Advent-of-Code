object Solution {
  def main(args: Array[String]): Unit = {
    val ids = scala.io.Source.stdin.mkString.split("\\s+").filter(_.nonEmpty).map(_.toLong)
    val counts = ids.groupBy(identity).view.mapValues(_.length).toSeq
    val desc = counts.sortBy(-_._2).take(3).map(_._1).product
    val asc = counts.sortBy(_._2).take(3).map(_._1).product
    println(desc)
    println(asc)
  }
}
