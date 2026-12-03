import sys

def main():
    lines = [l for l in sys.stdin.read().split() if l]
    h = len(lines)
    w = max(len(l) for l in lines)
    n = max(h, w)
    W = 3 * n + 1
    G = 0
    for r, l in enumerate(lines):
        for c, ch in enumerate(l):
            if ch == '#':
                G |= 1 << (r * W + c)

    def sh(g, o):
        return g >> o if o >= 0 else g << (-o)

    p1 = 0
    p2 = 0
    for a in range(1, n):
        for b in range(0, n):
            x = G & sh(G, a * W + b)
            if not x:
                continue
            x &= sh(G, -b * W + a)
            if not x:
                continue
            x &= sh(G, (a - b) * W + (a + b))
            cnt = x.bit_count()
            p2 += cnt
            if b == 0:
                p1 += cnt
    print(p1)
    print(p2)

main()
