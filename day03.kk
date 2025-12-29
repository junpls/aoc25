import util/prelude

fun parse-input()
  get-input().slice.parse
    many
      val bank = many
        digit()
      new-line()
      bank
  .maybe.unjust

fun max-indexed(bank: list<int>)
  var max := -1
  var index := -1
  bank.foreach-indexed fn (i, joltage)
    if joltage > max then
      max := joltage
      index := i
  (max, index)

fun max-joltage(bank: list<int>, num: int)
  var res := 0
  var remaining := bank
  list(1, num).foreach fn (i)
    val buffer = num - i
    val (digit, index) = max-indexed(remaining.take(remaining.length - buffer))
    res := res + pow(10, buffer) * digit
    remaining := remaining.drop(index + 1)
  res

pub fun part-one()
  parse-input().map(max-joltage(_, 2)).sum

pub fun part-two()
  parse-input().map(max-joltage(_, 12)).sum

pub fun main()
  with day(3)
  // with example-input

  // part-one()
  part-two()
