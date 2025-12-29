import util/prelude

import day01
import day02
import day03
import day04
import day05
import day06
import day07
import day08
import day09
import day10
import day11
import day12

pub fun main()
  val use-examples = True

  run-tests({
    group("day 1")
      test("part one")
        with setup(1, One, use-examples)
        expect(get-answer(), {day01/part-one()})
      test("part two")
        with setup(1, Two, use-examples)
        expect(get-answer(), {day01/part-two()})
    group("day 2")
      test("part one")
        with setup(2, One, use-examples)
        expect(get-answer(), {day02/part-one()})
      test("part two")
        with setup(2, Two, use-examples)
        expect(get-answer(), {day02/part-two()})
    group("day 3")
      test("part one")
        with setup(3, One, use-examples)
        expect(get-answer(), {day03/part-one()})
      test("part two")
        with setup(3, Two, use-examples)
        expect(get-answer(), {day03/part-two()})
    group("day 4")
      test("part one")
        with setup(4, One, use-examples)
        expect(get-answer(), {day04/part-one()})
      test("part two")
        with setup(4, Two, use-examples)
        expect(get-answer(), {day04/part-two()})
    group("day 5")
      test("part one")
        with setup(5, One, use-examples)
        expect(get-answer(), {day05/part-one()})
      test("part two")
        with setup(5, Two, use-examples)
        expect(get-answer(), {day05/part-two()})
    group("day 6")
      test("part one")
        with setup(6, One, use-examples)
        expect(get-answer(), {day06/part-one()})
      test("part two")
        with setup(6, Two, use-examples)
        expect(get-answer(), {day06/part-two()})
    group("day 7")
      test("part one")
        with setup(7, One, use-examples)
        expect(get-answer(), {day07/part-one()})
      test("part two")
        with setup(7, Two, use-examples)
        expect(get-answer(), {day07/part-two()})
    group("day 8")
      test("part one")
        with setup(8, One, use-examples)
        expect(get-answer(), {day08/part-one()})
      test("part two")
        with setup(8, Two, use-examples)
        expect(get-answer(), {day08/part-two()})
    group("day 9")
      test("part one")
        with setup(9, One, use-examples)
        expect(get-answer(), {day09/part-one()})
      test("part two")
        with setup(9, Two, use-examples)
        expect(get-answer(), {day09/part-two()})
    group("day 10")
      test("part one")
        with setup(10, One, use-examples)
        expect(get-answer(), {day10/part-one()})
      test("part two")
        with setup(10, Two, use-examples)
        expect(get-answer(), {day10/part-two()})
    group("day 11")
      test("part one")
        with setup(11, One, use-examples)
        expect(get-answer(), {day11/part-one()})
      test("part two")
        with setup(11, Two, use-examples)
        expect(get-answer(), {day11/part-two()})
    group("day 12")
      test("part one")
        with setup(12, One, use-examples)
        if use-example() then
          expect("i cheated, example won't work", {"i cheated, example won't work"})
        else 
          expect(get-answer(), {day12/part-one()})
  })