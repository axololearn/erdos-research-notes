"""Expand each heavy corner into six ordinary points and check the full order."""
from itertools import combinations, product
from pathlib import Path
from testigos import area, chain


def expand(base, m):
    p = [(m**3*x, m**3*y) for x,y in base[3:]]
    for (x,y), (a,b) in zip(base[:3], [(0,1), (-1,0), (1,0)]):
        for t in range(6):
            p.append((m**3*x - b*m*m*t + a*t*t, m**3*y + a*m*m*t + b*t*t))
    return p


def find_seven(seq, rest):
    if len(seq) == 7:
        raise ValueError(seq)
    for i, p in enumerate(rest):
        q = seq+[p]
        if len(q) < 4 or chain(q)+chain(reversed(q)) == len(q)+2:
            find_seven(q, rest[i+1:])


if __name__ == "__main__":
    assert __debug__
    src = Path(__file__).with_name('catorce.txt')
    points = expand([tuple(map(int, t.split())) for t in src.read_text().splitlines()], 1000)
    assert len(set(points)) == len(points) == 32
    assert all(area(*t) for t in combinations(points, 3))
    find_seven([], sorted(points))
    print("32 points, no convex heptagon")
    core = points[:14]
    pairs = [points[j:j+2] for j in (14, 20, 26)]
    small = core+sum(pairs, [])
    for x, y in pairs:
        assert len({area(x, y, z) > 0 for z in small if z not in (x, y)}) == 1
        for i, j in combinations(core, 2):
            assert area(i, j, x)*area(i, j, y) > 0
    for a, b, c in product(*pairs):
        assert area(a, b, c) > 0
        for p in core:
            assert min(area(a, b, p), area(b, c, p), area(c, a, p)) > 0
    print("20 points with three supported pairs")
