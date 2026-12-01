import sys
from collections import Counter

def main():
    data = sys.stdin.read().split()
    c = Counter(data)
    items = sorted(c.items(), key=lambda kv: kv[1])
    low = items[:3]
    high = items[-3:]
    p1 = 1
    for k, _ in high:
        p1 *= int(k)
    p2 = 1
    for k, _ in low:
        p2 *= int(k)
    print(p1)
    print(p2)

main()
