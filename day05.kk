import util/prelude

fun parse-ranges()
  many
    val from = pint()
    char('-')
    val to = pint()
    new-line()
    (from, to)

fun parse-ids()
  many
    val id = pint()
    new-line()
    id

fun parse-input()
  get-input().slice.parse
    val ranges = parse-ranges() 
    new-line()
    val ids = parse-ids()
    (ranges, ids)
  .maybe.unjust

pub fun part-one()
  val (ranges, ids) = parse-input()
  ids.filter(fn (id) ranges.any(fn ((from, to)) from <= id && to >= id)).length

pub fun part-two()
  val (ranges, _) = parse-input()
  var res := 0
  var largest := 0
  ranges.sort().foreach fn ((from, to))
    if from > largest then
      res := res + (to - from + 1)
      largest := to
    else if to > largest then
      res := res + (to - largest)
      largest := to
  res

pub fun main()
  with day(5)
  // with example-input

  // part-one()
  part-two()
