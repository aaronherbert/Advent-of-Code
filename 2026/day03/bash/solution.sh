#!/bin/bash
mapfile -t lines
H=${#lines[@]}
W=${#lines[0]}
declare -a g xs ys
n=0
for ((y=0;y<H;y++)); do
  row=${lines[y]}
  for ((x=0;x<W;x++)); do
    if [[ ${row:x:1} == "#" ]]; then
      g[y*W+x]=1
      xs[n]=$x; ys[n]=$y
      ((n++))
    fi
  done
done

p1=0
for ((i=0;i<n;i++)); do
  x=${xs[i]}; y=${ys[i]}
  for ((d=1; x+d<W && y+d<H; d++)); do
    if [[ -n ${g[y*W+x+d]} && -n ${g[(y+d)*W+x]} && -n ${g[(y+d)*W+x+d]} ]]; then
      ((p1++))
    fi
  done
done

c=0
for ((i=0;i<n;i++)); do
  xi=${xs[i]}; yi=${ys[i]}
  for ((j=0;j<n;j++)); do
    ((i==j)) && continue
    dx=$((xs[j]-xi)); dy=$((ys[j]-yi))
    ax=$((xi-dy)); ay=$((yi+dx))
    ((ax<0||ax>=W||ay<0||ay>=H)) && continue
    bx=$((xs[j]-dy)); by=$((ys[j]+dx))
    ((bx<0||bx>=W||by<0||by>=H)) && continue
    if [[ -n ${g[ay*W+ax]} && -n ${g[by*W+bx]} ]]; then
      ((c++))
    fi
  done
done

echo "$p1"
echo "$((c/4))"
