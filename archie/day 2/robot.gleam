import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string
import simplifile

const input_path = "input.txt"

pub fn main() {
  case simplifile.read(input_path) {
    Ok(contents) -> {
      let program = parse(contents)
      io.println("Part 1: " <> int.to_string(part1(program)))
      io.println("Part 2: " <> int.to_string(part2(program)))
    }
    Error(_) -> io.println("Could not read " <> input_path)
  }
}

/// Turn the program text into waypoint indices (r = 0 ... v = 5).
/// Anything that is not a colour letter (such as a trailing newline) is dropped.
pub fn parse(text: String) -> List(Int) {
  text
  |> string.to_graphemes
  |> list.filter_map(colour_index)
}

fn colour_index(letter: String) -> Result(Int, Nil) {
  case letter {
    "r" -> Ok(0)
    "o" -> Ok(1)
    "y" -> Ok(2)
    "g" -> Ok(3)
    "b" -> Ok(4)
    "v" -> Ok(5)
    _ -> Error(Nil)
  }
}

/// Steps from colour `from` to the next waypoint of colour `to`.
/// Staying on the same colour means a full lap of 6.
fn distance(from: Int, to: Int) -> Int {
  case { to - from + 6 } % 6 {
    0 -> 6
    steps -> steps
  }
}

/// Part 1: follow the program as written, starting on red.
pub fn part1(program: List(Int)) -> Int {
  let #(_, total) =
    list.fold(program, #(0, 0), fn(state, target) {
      let #(position, travelled) = state
      #(target, travelled + distance(position, target))
    })
  total
}

/// Part 2: reorder the program so every move is the longest one still available.
pub fn part2(program: List(Int)) -> Int {
  let counts =
    list.fold(program, dict.new(), fn(counts, colour) {
      let seen = dict.get(counts, colour) |> result.unwrap(0)
      dict.insert(counts, colour, seen + 1)
    })
  greedy(counts, 0, 0)
}

fn greedy(counts: Dict(Int, Int), position: Int, travelled: Int) -> Int {
  // Try the longest move first: 6 steps lands on the current colour again,
  // 5 steps on the colour just behind it, and so on.
  let best =
    list.find_map([6, 5, 4, 3, 2, 1], fn(steps) {
      let colour = { position + steps } % 6
      case dict.get(counts, colour) {
        Ok(left) if left > 0 -> Ok(#(colour, steps, left))
        _ -> Error(Nil)
      }
    })

  case best {
    Ok(#(colour, steps, left)) ->
      greedy(dict.insert(counts, colour, left - 1), colour, travelled + steps)
    Error(Nil) -> travelled
  }
}
