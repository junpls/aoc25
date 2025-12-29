module util/input

import std/os/file
import std/os/path
import std/time/timer
import std/text/parse

pub type part
  One
  Two

pub effect which-part
  ctl get-part(): part

pub fun part(num: part, body: () -> <which-part|e> a): <|e> a
  with ctl get-part() resume(num)
  body()

pub effect should-use-example
  ctl use-example(): bool

pub fun example-input(body: () -> <should-use-example|e> a): <|e> a
  with ctl use-example() resume(True)
  body()

pub effect which-day
  ctl get-day(): int

pub fun day(num: int, body: () -> <which-day,should-use-example|e> a): <|e> a
  with ctl get-day() resume(num)
  with ctl use-example() resume(False)
  body()

pub fun setup(day: int, part: part, example: bool, body: () -> <which-day,which-part,should-use-example|e> a): <|e> a
  with ctl get-day() resume(day)
  with ctl get-part() resume(part)
  with ctl use-example() resume(example)
  body()

pub fun get-input-folder()
  "./input/day" ++ get-day().show.pad-left(2, '0') ++ "/"

pub fun get-input(): <exn,fsys,which-day,should-use-example> string
  read-text-file((get-input-folder() ++ (if use-example() then "example" else "input") ++ ".txt").path)

pub fun get-input-lines(): <exn,fsys,which-day,should-use-example> list<string>
  get-input().lines.init

fun parse-part()
  pstring("example"); whitespace()
  val example = pint(); whitespace()
  pstring("actual"); whitespace()
  val actual = pint(); whitespace()
  (example, actual)

pub fun get-answer(): <exn,fsys,which-day,should-use-example,which-part> int
  read-text-file((get-input-folder() ++ "answers.txt").path).slice.parse({
    pstring("part one"); whitespace()
    val part-one = parse-part()
    pstring("part two"); whitespace()
    val part-two = parse-part()
    match get-part()
      One -> if use-example() then part-one.fst else part-one.snd
      Two -> if use-example() then part-two.fst else part-two.snd
  }).maybe.unjust