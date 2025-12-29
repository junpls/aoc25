import util/prelude

fun parse-input()
  get-input-lines()
    .map(_.split(",").map(_.parse-int.unjust.float64))
    .map(fn (a) (a[0].unjust, a[1].unjust, a[2].unjust))

fun find(nodes: list<ref<_h, int>>, node: int)
  val parent = !nodes[node].unjust
  if parent == -1 then
    return node
  else
    return find(nodes, parent)

fun get-distances-sorted(boxes: list<(float64, float64, float64)>)
  var distances: list<(float64, int, int)> := Nil
  boxes.foreach-indexed fn (i, (ax, ay, az))
    boxes.drop(i + 1).foreach-indexed fn (j, (bx, by, bz))
      distances := Cons((hypot(ax - bx, ay - by, az - bz), i, i + 1 + j), distances)
  distances := distances.sort()
  return distances

fun make-nodes(boxes: list<(float64, float64, float64)>)
  list(boxes.length).map(fn (i) ref(-1))

fun is-connected(nodes: list<ref<_h, int>>)
  nodes.filter(fn (node) !node == -1).length == 1

pub fun part-one()
  val boxes = parse-input()
  val distances = get-distances-sorted(boxes)
  val nodes = make-nodes(boxes)

  distances.take(if use-example() then 10 else 1000).foreach fn((_, a, b))
    val root-a = find(nodes, a)
    val root-b = find(nodes, b)
    if root-a != root-b then
      val root-b-node = nodes[root-b].unjust
      root-b-node := root-a
  
  var res: hash-map<int, int> := hash-map()

  for(boxes.length) fn (node)
    val root = find(nodes, node)
    val new-res = match res.get(root)
      Just(count) -> res.insert(root, count + 1)
      Nothing -> res.insert(root, 1)
    res := new-res
  
  var sizes: list<int> := Nil
  res.foreach fn (k, v)
    sizes := Cons(v, sizes)
  
  sizes.sort().take-last(3).foldl(1, (*))

pub fun part-two()
  val boxes = parse-input()
  val distances = get-distances-sorted(boxes)
  val nodes = make-nodes(boxes)

  with here <- early-exit
  distances.foreach fn((_, a, b))
    val root-a = find(nodes, a)
    val root-b = find(nodes, b)
    if root-a != root-b then
      val root-b-node = nodes[root-b].unjust
      root-b-node := root-a
      if is-connected(nodes) then
        val res: float64 = boxes[a].unjust.fst * boxes[b].unjust.fst
        here.exit(res.int)
  0

pub fun main()
  with day(8)
  // with example-input

  // part-one()
  part-two()
