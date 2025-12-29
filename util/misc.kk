module util/misc

import std/text/parse

pub fun space()
  many
    one-of(" \t")

pub fun new-line(): <parse> char
  char('\n')

pub fun trace(message: e, ?show: e -> string) : ()
  debug/trace(message.show)


pub named effect exit<s>
  final ctl exit(value: s): ()

pub fun early-exit(body) 
  with r <- named handler
    final ctl exit(?value)
      value
  body(r)