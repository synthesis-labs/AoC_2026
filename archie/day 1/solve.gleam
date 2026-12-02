import argv
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

pub fn main() -> Nil {
  let path = case argv.load().arguments {
    [path, ..] -> path
    [] -> "input.txt"
  }

  case simplifile.read(path) {
    Ok(text) -> {
      let ranked = text |> parse |> rank
      report("Part 1", "most", list.take(ranked, 3))
      report("Part 2", "least", ranked |> list.reverse |> list.take(3))
    }
    Error(reason) ->
      io.println_error(
        "Could not read " <> path <> ": " <> simplifile.describe_error(reason),
      )
  }
}

/// Turn the file's text into a list of IDs. Lines that aren't a whole
/// number (such as the blank line at the end) are skipped.
fn parse(text: String) -> List(Int) {
  text
  |> string.split("\n")
  |> list.filter_map(fn(line) { line |> string.trim |> int.parse })
}

/// Every distinct ID, ordered from most common to least common.
fn rank(ids: List(Int)) -> List(Int) {
  ids
  |> list.group(by: fn(id) { id })
  |> dict.map_values(fn(_id, copies) { list.length(copies) })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
  |> list.map(fn(entry) { entry.0 })
}

fn report(label: String, kind: String, ids: List(Int)) -> Nil {
  io.println(
    label
    <> ": "
    <> int.to_string(int.product(ids))
    <> "  ("
    <> kind
    <> " common IDs: "
    <> ids |> list.map(int.to_string) |> string.join(", ")
    <> ")",
  )
}