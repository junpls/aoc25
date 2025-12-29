import util/prelude

type cell
  Roll
  Empty

alias grid = (vector<vector<cell>>, int, int)

fun cell/show(c: cell)
  match c
    Roll -> "@"
    Empty -> "."

fun grid/show(grid: grid)
  try(fn ()
    val (floor, rows, cols) = grid
    var res := ""
    list(0, rows - 1).foreach fn (i)
      list(0, cols - 1).foreach fn (j)
        res := res ++ floor[i][j].show
      res := res ++ "\n"
    res
  , show)

fun parse-input()
  val floor = get-input().slice.parse
    many
      val row = many
        match one-of(".@")
          '.' -> Empty
          '@' -> Roll
      new-line()
      row.vector
  .maybe.unjust.vector
  val rows = floor.length
  val cols = floor[0].length
  (floor, rows, cols)

fun has-roll((floor, rows, cols): grid, i: int, j: int)
  if i < 0 || j < 0 || i >= rows || j >= cols then
    return False
  match floor[i][j]
    Roll -> True
    Empty -> False

val neighbors = [
  (-1, -1), (-1,  0), (-1,  1),
  ( 0, -1),           ( 0,  1),
  ( 1, -1), ( 1,  0), ( 1,  1)
]

fun remove-rolls(grid: grid)
  val (_, rows, cols) = grid
  var res := 0
  var new-floor: list<vector<cell>> := []
  var new-row: list<cell> := []
  list(0, rows - 1).foreach fn (i)
    new-row := []
    list(0, cols - 1).foreach fn (j)
      if has-roll(grid, i, j) then
        val rolls-around = neighbors.foldl(0, fn (curr, (di, dj)) curr + (if has-roll(grid, i + di, j + dj) then 1 else 0))
        if rolls-around < 4 then
          new-row := Cons(Empty, new-row)
          res := res + 1
        else
          new-row := Cons(Roll, new-row)
      else
          new-row := Cons(Empty, new-row)
    new-floor := Cons(new-row.reverse.vector, new-floor)
  (res, new-floor.reverse.vector)

pub fun part-one()
  parse-input().remove-rolls().fst

pub fun part-two()
  val (floor-, rows, cols) = parse-input()
  var floor := floor-
  var res := 0
  with here <- early-exit
  while { True }
    val (removed, next-floor) = remove-rolls((floor, rows, cols))
    res := res + removed
    floor := next-floor
    if removed == 0 then
      here.exit(res)
  res

pub fun main()
  with day(4)
  // with example-input

  // part-one()
  part-two()
