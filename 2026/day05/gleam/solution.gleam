import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/set
import gleam/string

@external(erlang, "aoc_stdin", "read_all")
fn read_all() -> String

type Button {
  Append(String)
  Mul(Int)
  Div(Int)
  Rep(String, String)
  Oct
  Bksp
}

fn num(s: String) -> Int {
  int.parse(s) |> result.unwrap(0)
}

fn parse_button(tok: String) -> Button {
  let t =
    tok
    |> string.replace("[", "")
    |> string.replace("]", "")
  case t {
    "oct" -> Oct
    "bksp" -> Bksp
    _ ->
      case string.split_once(t, "->") {
        Ok(#(a, b)) -> Rep(a, b)
        Error(_) ->
          case t {
            "*" <> r -> Mul(num(r))
            "/" <> r -> Div(num(r))
            _ -> Append(t)
          }
      }
  }
}

fn apply(b: Button, v: Int) -> Int {
  case b {
    Append(a) ->
      case v {
        0 -> num(a)
        _ -> num(int.to_string(v) <> a)
      }
    Mul(a) -> v * a
    Div(a) ->
      case a {
        0 -> 0
        _ -> v / a
      }
    Rep(a, c) -> num(string.replace(int.to_string(v), a, c))
    Oct -> num(int.to_base_string(v, 8) |> result.unwrap("0"))
    Bksp -> num(string.drop_end(int.to_string(v), 1))
  }
}

fn part1(buttons: List(Button), s: set.Set(Int), n: Int) -> set.Set(Int) {
  case n {
    0 -> s
    _ -> {
      let ns =
        set.fold(s, s, fn(acc, v) {
          list.fold(buttons, acc, fn(a, b) { set.insert(a, apply(b, v)) })
        })
      part1(buttons, ns, n - 1)
    }
  }
}

fn part2(
  buttons: List(Button),
  frontier: List(Int),
  seen: set.Set(Int),
) -> set.Set(Int) {
  case frontier {
    [] -> seen
    _ -> {
      let #(next, seen2) =
        list.fold(frontier, #([], seen), fn(acc, v) {
          list.fold(buttons, acc, fn(acc2, b) {
            let #(nl, sn) = acc2
            let r = apply(b, v)
            case r <= 9999 && !set.contains(sn, r) {
              True -> #([r, ..nl], set.insert(sn, r))
              False -> acc2
            }
          })
        })
      part2(buttons, next, seen2)
    }
  }
}

fn sum(s: set.Set(Int)) -> Int {
  set.fold(s, 0, fn(a, v) { a + v })
}

pub fn main() -> Nil {
  let buttons =
    read_all()
    |> string.replace("\n", " ")
    |> string.replace("\r", " ")
    |> string.split(" ")
    |> list.map(string.trim)
    |> list.filter(fn(x) { x != "" })
    |> list.map(parse_button)
  let a = sum(part1(buttons, set.from_list([0]), 3))
  let b = sum(part2(buttons, [0], set.from_list([0])))
  io.println(int.to_string(a))
  io.println(int.to_string(b))
}
