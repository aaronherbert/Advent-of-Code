#!/usr/bin/env bash
declare -A c
while read -r x; do
  [[ -z $x ]] && continue
  x=${x//$'\r'/}
  c[$x]=$(( ${c[$x]:-0} + 1 ))
done
out=""
for k in "${!c[@]}"; do
  out+="${c[$k]} $k"$'\n'
done
p1=1
while read -r n id; do
  p1=$((p1*id))
done < <(printf '%s' "$out" | sort -k1,1nr | head -n 3)
p2=1
while read -r n id; do
  p2=$((p2*id))
done < <(printf '%s' "$out" | sort -k1,1n | head -n 3)
echo "$p1"
echo "$p2"
