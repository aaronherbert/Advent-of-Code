#!/bin/bash
read -r s
s=${s//[^roygbv]/}
declare -A idx=([r]=0 [o]=1 [y]=2 [g]=3 [b]=4 [v]=5)
cnt=(0 0 0 0 0 0)
p=0
t1=0
n=${#s}
for ((i=0;i<n;i++)); do
  c=${idx[${s:i:1}]}
  cnt[c]=$((cnt[c]+1))
  d=$(( (c-p+6)%6 ))
  ((d==0)) && d=6
  t1=$((t1+d))
  p=$c
done
p=0
t2=0
for ((i=0;i<n;i++)); do
  for ((d=6;d>=1;d--)); do
    c=$(( (p+d)%6 ))
    if ((cnt[c]>0)); then
      cnt[c]=$((cnt[c]-1))
      t2=$((t2+d))
      p=$c
      break
    fi
  done
done
echo "$t1"
echo "$t2"
