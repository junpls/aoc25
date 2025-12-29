module util/list

pub fun zip-n(xxs: list<list<a>>): exn list<list<a>>
  val first-list = xxs[0].unjust
  list(0, first-list.length - 1).map(fn (i)
    list(0, xxs.length - 1).map(fn (j)
      xxs[j].unjust[i].unjust
    )
  )

pub fun multiply(nums: list<int>): int
  nums.foldl(1, (*))
  
pub fun take-last( xs : list<a>, n : int ) : list<a>
  xs.drop(xs.length - n)

pub fun list(length: int)
  list(0, length - 1)

pub fun rotate-left(xs: list<a>): list<a>
  match xs
    Nil -> Nil
    Cons(head, tail) -> tail ++ [head]

pub fun pairwise(xs: list<a>): list<(a, a)>
  zip(xs, xs.rotate-left)

pub fun contains(list: list<a>, search: a, ?(==): (a, a) -> bool)
  match list
    Nil -> False
    Cons(x, xs) -> if x == search then True else contains(xs, search)

pub fun show(vec: vector<a>, ?show: (a) -> string)
  vec.list.show()