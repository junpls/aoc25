import util/prelude
import std/data/linearset
import std/data/linearmap

fun parse-input()
  val non-empty = get-input-lines()
    .map(list)
    .map(fn (chars) chars.map-indexed(fn (i, c) (i, c)))
    .map(fn (chars) chars.filter(fn ((_, c)) c != '.'))
  val start = non-empty[0].unjust[0].unjust.fst
  (non-empty.drop(1).map(fn (chars)
    chars.map(fn ((pos, _)) pos).linear-set
  ), start)

pub fun part-one()
  val (splitter-rows, start) = parse-input()
  var num-splits := 0
  splitter-rows.foldl(
    linear-set([start]),
    fn (rays, splitters)
      val hits = rays.intersection(splitters).list
      num-splits := num-splits + hits.length
      hits.foldl(rays, fn (acc, hit) acc + (hit - 1) + (hit + 1)) - splitters
  )
  num-splits

pub fun part-two()
  val (splitter-rows, start) = parse-input()

  fun add-charge(rays: linearMap<int, int>, ray-position, ray-paths)
    val existing = rays.lookup(ray-position).default(0)
    rays.set(ray-position, existing + ray-paths)

  splitter-rows.foldl(
    LinearMap([(start, 1)]),
    fn (rays, splitters)
      rays.internal.foldl(LinearMap([]), fn (acc, (ray-position, ray-paths))
        if splitters.member(ray-position) then
          acc
            .add-charge(ray-position - 1, ray-paths)
            .add-charge(ray-position + 1, ray-paths)
        else
          acc.add-charge(ray-position, ray-paths)
      )
  )
  .values.sum

pub fun main()
  with day(7)
  // with example-input

  // part-one()
  part-two()
