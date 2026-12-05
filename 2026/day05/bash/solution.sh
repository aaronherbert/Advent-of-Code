#!/bin/bash
mapfile -t BT < <(cat | grep -o '\[[^]]*\]' | tr -d '[]')
LIM=0
r=0
apply() {
  local v=$1 t=$2 s
  case $t in
    \**) r=$((v * ${t#\*})) ;;
    /*) if (( ${t#/} == 0 )); then r=$v; else r=$((v / ${t#/})); fi ;;
    *-\>*)
      s=${v//${t%%->*}/${t##*->}}
      [[ -z $s ]] && s=0
      r=$((10#$s)) ;;
    oct) printf -v r '%o' "$v" ;;
    bksp)
      s=${v%?}
      [[ -z $s ]] && s=0
      r=$s ;;
    *)
      if (( v == 0 )); then s=$t; else s=$v$t; fi
      r=$((10#$s)) ;;
  esac
  if (( LIM > 0 && ${#r} > LIM )); then r=$v; fi
}

# Part 1
declare -A seen
seen[0]=1
front=(0)
for step in 1 2 3; do
  nxt=()
  for v in "${front[@]}"; do
    for t in "${BT[@]}"; do
      apply "$v" "$t"
      if [[ -z ${seen[$r]} ]]; then
        seen[$r]=1
        nxt+=("$r")
      fi
    done
  done
  front=("${nxt[@]}")
done
sum1=0
for k in "${!seen[@]}"; do sum1=$((sum1 + k)); done

# Part 2
LIM=4
declare -A s2
s2[0]=1
q=(0)
h=0
sum2=0
while (( h < ${#q[@]} )); do
  v=${q[h]}
  h=$((h+1))
  sum2=$((sum2 + v))
  for t in "${BT[@]}"; do
    apply "$v" "$t"
    if [[ -z ${s2[$r]} ]]; then
      s2[$r]=1
      q+=("$r")
    fi
  done
done

echo "$sum1"
echo "$sum2"
