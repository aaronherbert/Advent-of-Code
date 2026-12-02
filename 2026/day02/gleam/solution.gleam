import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string

@external(erlang, "aoc_stdin", "read_all")
fn read_all() -> String

fn idx(c: String) -> Int {
  case c {
    "r" -> 0
    "o" -> 1
    "y" -> 2
    "g" -> 3
    "b" -> 4
    _ -> 5
  }
}

fn dist(c: Int, t: Int) -> Int {
  let d = { t - c + 6 } % 6
  case d {
    0 -> 6
    _ -> d
  }
}

fn pick(counts: Dict(Int, Int), pos: Int, d: Int) -> Int {
  let t = { pos + d } % 6
  case result.unwrap(dict.get(counts, t), 0) > 0 || d == 1 {
    True -> t
    False -> pick(counts, pos, d - 1)
  }
}

fn loop(counts: Dict(Int, Int), pos: Int, total: Int, remaining: Int) -> Int {
  case remaining {
    0 -> total
    _ -> {
      let t = pick(counts, pos, 6)
      let n = result.unwrap(dict.get(counts, t), 0)
      loop(dict.insert(counts, t, n - 1), t, total + dist(pos, t), remaining - 1)
    }
  }
}

pub fn main() -> Nil {
  let prog =
    read_all()
    |> string.trim
    |> string.to_graphemes
    |> list.map(idx)
  let #(_, p1) =
    list.fold(prog, #(0, 0), fn(acc, t) {
      #(t, acc.1 + dist(acc.0, t))
    })
  let counts =
    list.fold(prog, dict.new(), fn(d, t) {
      dict.insert(d, t, result.unwrap(dict.get(d, t), 0) + 1)
    })
  let p2 = loop(counts, 0, 0, list.length(prog))
  io.println(int.to_string(p1))
  io.println(int.to_string(p2))
}
