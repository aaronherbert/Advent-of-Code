import sys

def minp(s):
    known = [(i, c) for i, c in enumerate(s) if c != '?']
    n = len(s)
    for p in range(1, n + 1):
        arr = {}
        ok = True
        for i, c in known:
            r = i % p
            v = arr.get(r)
            if v is None:
                arr[r] = c
            elif v != c:
                ok = False
                break
        if ok:
            return p
    return max(n, 1)

def main():
    lines = [l.strip() for l in sys.stdin.read().split('\n') if l.strip()]
    print(sum(minp(l) for l in lines))
    print(minp(''.join(lines)))

main()
