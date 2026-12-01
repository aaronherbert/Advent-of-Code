import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/string

@external(erlang, "aoc_stdin", "read_all")
fn read_all() -> String

fn product(xs: List(#(Int, Int))) -> Int {
  list.fold(list.take(xs, 3), 1, fn(acc, p) { acc * p.0 })
}

pub fn main() -> Nil {
  let ids =
    read_all()
    |> string.split("\n")
    |> list.map(string.trim)
    |> list.filter(fn(s) { s != "" })
    |> list.filter_map(int.parse)
  let counts =
    list.fold(ids, dict.new(), fn(d, x) {
      dict.upsert(d, x, fn(o) {
        case o {
          Some(n) -> n + 1
          None -> 1
        }
      })
    })
  let asc =
    dict.to_list(counts)
    |> list.sort(fn(a, b) { int.compare(a.1, b.1) })
  let desc = list.reverse(asc)
  io.println(int.to_string(product(desc)))
  io.println(int.to_string(product(asc)))
}
