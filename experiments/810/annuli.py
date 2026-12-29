"""Exact checks for the random-line construction on small integer grids."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import isqrt

if not __debug__:
    raise SystemExit("Run without -O")


def ball(a, b):
    r = isqrt(b)
    return {u for u in product(range(-r, r+1), repeat=3)
            if a <= sum(t*t for t in u) <= b}


def sub(u, v):
    return (u[0]-v[0], u[1]-v[1], u[2]-v[2])


def test(p, radius2, width):
    assert all(p % i for i in range(2, isqrt(p)+1))
    assert 4*radius2 < p*p and 4*width < p*p
    S = ball(radius2-width, radius2)
    short = ball(1, 4*width)
    E = [(x, y, sub(y, x)) for x in S for y in S if sub(y, x) in S]
    assert E
    bad = collisions = small = checked = pairs = 0
    largest = 0
    for i in range(3):
        for z in product(range(p), repeat=2-i):
            v = (0,)*i + (1,) + z

            def ind(x):
                # Class modulo the line spanned by v.
                return tuple((x[j]-x[i]*v[j]) % p for j in range(3) if j != i)

            sizes = Counter(map(ind, S))
            collisions += sum(t*(t-1) for t in sizes.values())
            ns = sum(ind(x) == (0, 0) for x in short)
            small += ns
            if ns:
                bad += 1
                continue
            cl = {x: ind(x) for x in S}
            edges = defaultdict(list)
            corners = set()
            for x, y, delta in E:
                a, b = cl[x], cl[y]
                assert cl[delta] == ((b[0]-a[0]) % p, (b[1]-a[1]) % p)
                edges[a, b, delta].append((x, y))
                corners.add((x, y))
            checked += len(corners)
            assert len(corners) == len(E)
            for same in edges.values():
                largest = max(largest, len(same))
                for (x, y), (u, w) in combinations(same, 2):
                    assert x != u and y != w
                    assert (x, w) not in corners and (u, y) not in corners
                    pairs += 1
    # Each nonzero index belongs to just one line.
    assert collisions == len(S)*(len(S)-1)
    assert small == len(short)
    assert checked == len(E)*(1+p+p*p-bad)
    print(p, radius2, width, len(S), len(E), bad, checked, pairs, largest)
    return pairs


if __name__ == "__main__":
    print("p R2 w shell edges discarded incidences pairs max_matching")
    assert sum(test(*q) for q in ((11, 19, 2), (13, 28, 2), (17, 43, 3),
                                  (19, 71, 4), (23, 91, 6))) > 0
