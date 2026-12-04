#!/bin/bash
mapfile -t lines

solve() {
  local s=$1 n=${#1} i p r ok
  local -a pos=() chr=() c
  local m=0 ch
  for ((i=0;i<n;i++)); do
    ch=${s:i:1}
    if [[ $ch != '?' ]]; then
      pos[m]=$i; chr[m]=$ch; ((m++))
    fi
  done
  for ((p=1;p<n;p++)); do
    c=()
    ok=1
    for ((i=0;i<m;i++)); do
      r=$((pos[i]%p))
      if [[ -z ${c[r]} ]]; then
        c[r]=${chr[i]}
      elif [[ ${c[r]} != "${chr[i]}" ]]; then
        ok=0; break
      fi
    done
    if ((ok)); then
      RES=$p
      return
    fi
  done
  RES=$((n>0?n:0))
}

total=0
all=""
for l in "${lines[@]}"; do
  l=${l//[$'\r ']/}
  [[ -z $l ]] && continue
  all+=$l
  solve "$l"
  ((total+=RES))
done
echo "$total"
solve "$all"
echo "$RES"
