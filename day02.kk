import util/prelude
import std/data/linearset

fun parse-input()
  get-input().slice.parse
    sep-by({
      val from = pint()
      char('-')
      val to = pint()
      (from, to)
    }, {char(',')})
  .maybe.unjust

fun list-all-invalid-numbers(num-half-digits: int)
  val from = pow(10, num-half-digits - 1)
  val to = pow(10, num-half-digits) - 1
  list(from, to).map(fn (halfnum) halfnum * pow(10, num-half-digits) + halfnum)

fun count-invalid((from, to): (int, int))
  var num-digits-from := from.show.count
  if num-digits-from % 2 != 0 then
    num-digits-from := num-digits-from + 1
  val num-digits-to = to.show.count
  
  list(num-digits-from, num-digits-to, 2)
    .flatmap(fn (digits)
      list-all-invalid-numbers(digits / 2)
        .filter(fn (num) num >= from && num <= to) 
    )
    .sum

fun n-digit-numbers(n: int)
  val from = pow(10, n - 1)
  val to = pow(10, n) - 1
  list(from, to)

fun list-all-invalid-numbers-two(digits: int, min: int, max: int)
  if digits < 2 then
    return []

  list(1, digits - 1)
    .map(fn (num) (num, (divmod(digits, num))))
    .filter(fn ((_, (_, rem))) rem == 0)
    .map(fn ((a, (b, _))) (a, b))
    .flatmap(fn ((a, b))
      n-digit-numbers(a)
        .map(fn (num)
          list(0, b - 1).foldl(0, fn (acc, curr) acc + num * pow(10, curr * a))
        )
        .filter(fn (num) num >= min && num <= max)
    )
    .linear-set
    .list

fun count-invalid-two((from, to): (int, int))
  val num-digits-from = from.show.count
  val num-digits-to = to.show.count
  
  list(num-digits-from, num-digits-to)
    .flatmap(fn (digits)
      list-all-invalid-numbers-two(digits, from, to)
    )
    .sum

pub fun part-one()
  parse-input().map(count-invalid).sum

pub fun part-two()
  parse-input().map(count-invalid-two).sum

pub fun main()
  with day(2)
  // with example-input

  // part-one()
  part-two()
