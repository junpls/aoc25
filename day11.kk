import util/prelude
import std/os/file
import std/os/path

alias device-graph = hash-map<string, list<string>> 

fun parse-input(example-suffix: string)
  /// Day 11 breaks my nifty input effects, because part 1 and 2 have different example inputs. Why, Eric, why!?
  val lines = read-text-file((get-input-folder() ++ (if use-example() then ("example" ++ example-suffix) else "input") ++ ".txt").path).lines.init
  var res: device-graph := hash-map(lines.length)
  lines.foreach fn (line)
    val s = line.split(": ")
    val from = s[0].unjust
    val tos = s[1].unjust.split(" ")
    res := res.insert(from, tos)
  res

fun count-paths(graph: device-graph, from: string, to: string)
  var cache: hash-map<string, int> := hash-map() 

  fun count-to(start: string, end: string)
    match cache.get(start)
      Just(dist) -> return dist
      _ -> ()
    if start == end then
      cache := cache.insert(start, 1)
      return 1
    if start == "out" then
      cache := cache.insert(start, 0)
      return 0
    match graph.get(start)
      Just(next) ->
        val dist = next.map(count-to(_, end)).sum
        cache := cache.insert(start, dist)
        dist
      Nothing -> 0
  
  count-to(from, to)

pub fun part-one()
  parse-input("1").count-paths("you", "out")

pub fun part-two()
  val graph = parse-input("2")
  
  val svt-to-fft = graph.count-paths("svr", "fft")
  val fft-to-dac = graph.count-paths("fft", "dac")
  val dac-to-out = graph.count-paths("dac", "out")

  svt-to-fft * fft-to-dac * dac-to-out 

pub fun main()
  with day(11)
  // with example-input

  // part-one()
  part-two()
