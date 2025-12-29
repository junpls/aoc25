import util/prelude

fun parse-input()
  get-input().slice.parse
  .maybe.unjust


pub fun main()
  with day(0)
  // with example-input

  parse-input()
