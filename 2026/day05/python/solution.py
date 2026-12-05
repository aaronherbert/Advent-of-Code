import sys
import re


def main():
    data = sys.stdin.read()
    toks = re.findall(r'\[([^\]]*)\]', data)
    ops = []
    for t in toks:
        t = t.strip()
        if t == 'oct':
            ops.append(lambda v: int(format(v, 'o')))
        elif t == 'bksp':
            ops.append(lambda v: v // 10)
        elif '->' in t:
            a, b = t.split('->')
            ops.append(lambda v, a=a, b=b: int(str(v).replace(a, b)))
        elif t[0] == '*':
            n = int(t[1:])
            ops.append(lambda v, n=n: v * n)
        elif t[0] == '/':
            n = int(t[1:])
            ops.append(lambda v, n=n: v // n)
        else:
            ops.append(lambda v, t=t: int(t) if v == 0 else int(str(v) + t))

    def run(limit, steps):
        seen = {0}
        frontier = {0}
        k = 0
        while frontier and (steps is None or k < steps):
            k += 1
            new = set()
            for v in frontier:
                for op in ops:
                    r = op(v)
                    if limit and r > 9999:
                        continue
                    if r not in seen:
                        seen.add(r)
                        new.add(r)
            frontier = new
        return sum(seen)

    print(run(False, 3))
    print(run(True, None))


main()
