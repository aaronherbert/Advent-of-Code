import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/string

@external(erlang, "aoc_stdin", "read_all")
fn read_all() -> String

fn check(l: List(#(Int, String)), p: Int, d: dict.Dict(Int, String)) -> Bool {
  case l {
    [] -> True
    [#(i, c), ..rest] -> {
      let r = i % p
      case dict.get(d, r) {
        Ok(x) ->
          case x == c {
            True -> check(rest, p, d)
            False -> False
          }
        Error(_) -> check(rest, p, dict.insert(d, r, c))
      }
    }
  }
}

fn find(known: List(#(Int, String)), p: Int) -> Int {
  case check(known, p, dict.new()) {
    True -> p
    False -> find(known, p + 1)
  }
}

fn solve(s: String) -> Int {
  let known =
    string.to_graphemes(s)
    |> list.index_map(fn(c, i) { #(i, c) })
    |> list.filter(fn(x) { x.1 != "?" })
  find(known, 1)
}

pub fn main() -> Nil {
  let lines =
    read_all()
    |> string.split("\n")
    |> list.map(string.trim)
    |> list.filter(fn(l) { l != "" })
  let p1 = list.fold(lines, 0, fn(acc, l) { acc + solve(l) })
  let p2 = solve(string.concat(lines))
  io.println(int.to_string(p1))
  io.println(int.to_string(p2))
}
