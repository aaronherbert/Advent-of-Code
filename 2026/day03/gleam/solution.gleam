import gleam/int
import gleam/io
import gleam/list
import gleam/set
import gleam/string

@external(erlang, "aoc_stdin", "read_all")
fn read_all() -> String

fn fold_range(lo: Int, hi: Int, acc: a, f: fn(a, Int) -> a) -> a {
  case lo > hi {
    True -> acc
    False -> fold_range(lo + 1, hi, f(acc, lo), f)
  }
}

fn count_ab(trees: set.Set(Int), w: Int, h: Int, a: Int, b: Int) -> Int {
  let xhi = w - 1 - a
  let yhi = h - 1 - a - b
  case xhi < b || yhi < 0 {
    True -> 0
    False ->
      fold_range(0, yhi, 0, fn(acc, y) {
        fold_range(b, xhi, acc, fn(acc2, x) {
          let has = fn(px, py) { set.contains(trees, py * w + px) }
          case
            has(x, y)
            && has(x + a, y + b)
            && has(x + a - b, y + b + a)
            && has(x - b, y + a)
          {
            True -> acc2 + 1
            False -> acc2
          }
        })
      })
  }
}

pub fn main() -> Nil {
  let lines =
    read_all()
    |> string.trim
    |> string.split("\n")
    |> list.map(string.trim)
    |> list.filter(fn(l) { l != "" })
  let h = list.length(lines)
  let w = case lines {
    [f, ..] -> string.length(f)
    [] -> 0
  }
  let trees =
    lines
    |> list.index_map(fn(line, y) {
      line
      |> string.to_graphemes
      |> list.index_map(fn(c, x) { #(c, x) })
      |> list.filter_map(fn(p) {
        case p.0 {
          "#" -> Ok(y * w + p.1)
          _ -> Error(Nil)
        }
      })
    })
    |> list.flatten
    |> set.from_list
  let m = int.max(w, h)
  let p1 =
    fold_range(1, m, 0, fn(acc, a) { acc + count_ab(trees, w, h, a, 0) })
  let p2 =
    fold_range(1, m, 0, fn(acc, a) {
      fold_range(0, m, acc, fn(acc2, b) {
        case a + b < m {
          True -> acc2 + count_ab(trees, w, h, a, b)
          False -> acc2
        }
      })
    })
  io.println(int.to_string(p1))
  io.println(int.to_string(p2))
}
