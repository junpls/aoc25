import util/prelude

fun parse-shape()
  pint()
  char(':')
  new-line()
  val rows = many1
    val row = many1({one-of("#.")})
    new-line()
    row
  new-line()
  rows

fun parse-region()
  val rows = pint()
  char('x')
  val cols = pint()
  char(':')
  val quantities = many
    char(' ')
    pint()
  new-line()
  ((rows, cols), quantities)

fun parse-input()
  get-input().slice.parse
    val shapes = many(parse-shape)
    val regions = many(parse-region)
    (shapes, regions)
  .maybe.unjust

pub fun part-one()
  val (_, regions) = parse-input()
  /// Thank you, Santa! 🎅
  regions.filter(fn (((rows, cols), quantities)) rows * cols > quantities.sum * 7).length

pub fun main()
  with day(12)
  // with example-input

  part-one()
