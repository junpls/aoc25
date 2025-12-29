import util/prelude

pub fun part-one()
  val lines = get-input-lines()
  val total-nums = lines.length - 1;
  lines.map(fn (line) -> line.find-all(regex("\\S+"))).take(total-nums + 1)
      .zip-n()
      .map(fn (line)
        val numbers = line.take(total-nums).map(fn (i) parse-int(i).unjust)
        match line[total-nums].unjust
          "+" -> numbers.sum
          "*" -> numbers.multiply
      )
      .sum

pub fun part-two()
  val grid = get-input-lines().map(fn (line) line.list ++ [' '])
  val width = grid[0].unjust.length
  val height = grid.length
  var current-op := '+'
  var current-res := 0
  var res := 0
  list(0, width - 1).foreach fn (i)
    match grid[height - 1].unjust[i].unjust
      '+' -> 
        current-res := 0
        current-op := '+'
      '*' ->
        current-res := 1
        current-op := '*'
      _ -> ()
    match list(0, height - 2).map(fn (j) grid[j].unjust[i].unjust.string).join().trim.parse-int()
      Just(num) ->
        match current-op
          '+' -> current-res := current-res + num
          '*' -> current-res := current-res * num
      Nothing -> res := res + current-res
  res

pub fun main()
  with day(6)
  // with example-input

  // part-one()
  part-two()
