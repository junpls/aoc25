import util/prelude

type rotation-direction
  Left
  Right

struct rotation
  direction: rotation-direction
  steps: int

fun parse-input()
  get-input().slice.parse
    many
      val direction: rotation-direction = match one-of("LR")
        'L' -> Left
        'R' -> Right
      val steps = pint()
      new-line()
      Rotation(direction, steps)
  .maybe.unjust

fun count-zeroes(rotations: list<rotation>)
  var zeroes := 0
  var current-rotation := 50

  rotations.foreach fn (rot)
    match rot.direction
      Left -> current-rotation := current-rotation - rot.steps
      Right -> current-rotation := current-rotation + rot.steps
    current-rotation := current-rotation % 100
    if current-rotation == 0 then
      zeroes := zeroes + 1

  zeroes

pub fun part-one()
  parse-input().count-zeroes()

pub fun part-two()
  var zeroes := 0
  var current-rotation := 50

  parse-input().foreach fn (rot)
    match rot.direction
      Left -> {
        zeroes := zeroes + ((((current-rotation - 100).abs % 100) + rot.steps) / 100)
        current-rotation := current-rotation - rot.steps
      }
      Right -> {
        zeroes := zeroes + ((current-rotation + rot.steps) / 100)
        current-rotation := current-rotation + rot.steps
      }
    current-rotation := current-rotation % 100

  zeroes

fun part-two-sneaky()
  parse-input()
    .flatmap(fn (rot) Rotation(rot.direction, 1).replicate(rot.steps))
    .count-zeroes()

pub fun main()
  with day(1)
  // with example-input

  // part-one()
  // part-two()
  part-two-sneaky()
  