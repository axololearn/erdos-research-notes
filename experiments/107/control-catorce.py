"""Independent control by products of orientations on four-point subsets."""
from itertools import combinations
from math import prod
from pathlib import Path


def orient(a, b, c):
    u, v, w = a[0], b[0], c[0]
    d = u*(b[1]-c[1])+v*(c[1]-a[1])+w*(a[1]-b[1])
    assert d != 0
    return 1 if d > 0 else -1


if __name__ == "__main__":
    assert __debug__
    src = Path(__file__).with_name('catorce.txt')
    p = [tuple(map(int, t.split())) for t in src.read_text().splitlines()]
    assert len(p) == 17
    signs = {t:orient(*(p[i] for i in t)) for t in combinations(range(17), 3)}
    for i in range(3,17):
        assert signs[0,1,i] == signs[1,2,i] == -signs[0,2,i] == signs[0,1,2]
    convex = {q for q in combinations(range(17), 4)
              if prod(signs[t] for t in combinations(q, 3)) == 1}
    totals = [0]*4
    for size in range(3,9):
        for t in combinations(range(17), size):
            h = sum(i < 3 for i in t)
            if size+h < 6:
                continue
            if all(q in convex for q in combinations(t, 4)):
                assert size+h == 6
                totals[h] += 1
    print(totals)
    assert totals == [201, 224, 91, 1]
