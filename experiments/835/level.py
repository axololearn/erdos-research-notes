"""Check the partial-matching support identity on S(5,6,12)."""
from collections import Counter
from itertools import combinations
from math import comb, factorial
from orientation import systems


def matchings(points):
    if not points:
        yield ()
        return
    x = points[0]
    for i, y in enumerate(points[1:], 1):
        for tail in matchings(points[1:i] + points[i + 1:]):
            yield ((x, y),) + tail


def bound(k):
    m = k - 2
    return (factorial(k)**2 // (4 * factorial(m)),
            comb(2*k, 2)*factorial(k-1)**2 // (4 * factorial(m)))


def verify():
    blocks = systems(6)
    V = tuple(1 << i for i in range(12))
    support, active, tests = Counter(), set(), Counter()
    for free in combinations(V, 4):
        pairs = [a + b for a, b in combinations(free, 2)]
        for matching in matchings(tuple(i for i in V if i not in free)):
            signs = [(0, 1)]
            for x, y in matching:
                signs = [(m+z, s*t) for m, s in signs for z, t in ((x, 1), (y, -1))]
            values = {sum(s for m, s in signs if m + p in blocks) % 3 for p in pairs}
            assert len(values) == 1
            residue = values.pop()
            support[residue] += 1
            if residue:
                active.update(matching)
                tests.update(pairs)
    assert sum(support.values()) == 51975 and len(active) == len(tests) == 66
    assert support[1] + support[2] >= bound(6)[1]
    print('k=6', sorted(support.items()), len(active), sorted(set(tests.values())), bound(6))
    print('k=16', [comb(32-s, 16)//17 for s in range(7)], bound(16))


if __name__ == '__main__':
    verify()
