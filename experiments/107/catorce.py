"""Check all convex subsets of a weighted configuration with three heavy anchors."""
from itertools import combinations
from pathlib import Path
from collections import Counter
from testigos import area, chain


def verify(points):
    assert len(points) == len(set(points)) == 17
    assert all(area(*t) for t in combinations(points, 3))
    a, b, c = points[:3]
    assert area(a, b, c) > 0
    for p in points[3:]:
        assert min(area(a, b, p), area(b, c, p), area(c, a, p)) > 0
    freq = Counter()
    for size in range(1, len(points)+1):
        for subset in combinations(range(len(points)), size):
            seq = sorted(points[i] for i in subset)
            if size < 3 or chain(seq)+chain(reversed(seq)) == size+2:
                heavy = sum(i < 3 for i in subset)
                assert size+heavy <= 6
                if size+heavy == 6:
                    freq[heavy] += 1
    return sorted(freq.items())


if __name__ == "__main__":
    assert __debug__
    src = Path(__file__).with_name('catorce.txt')
    print(verify([tuple(map(int, t.split())) for t in src.read_text().splitlines()]))
