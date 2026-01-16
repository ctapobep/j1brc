#!/bin/bash

sources=$(ls ./loop-unrolling-branchless*.asm)
for next in $sources; do
  prog="$(basename "$next" .asm)"
  cc "$next" -o "$prog"
  printf "\033[0;1m%s\033[0m\n" "$next"
  time "./$prog"
  rm "./$prog"
done