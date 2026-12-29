"""Directly verify the rectangular constructions and all same-colour pairs."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, permutations, product
from math import lcm, perm

if not __debug__:
    raise RuntimeError("Use Python with assertions enabled")


def verify(rows, n, matches):
    assert len(rows) > 0 and len(matches) == n
    count = Counter()
    sizes = Counter()
    tests = 0
    for match in matches:
        assert len(set(match)) == len(set(match.values())) == len(match)
        for x, y in match.items():
            assert 0 <= x < len(rows) and 0 <= y < n and rows[x].get(y) is not None
            count[x, y] += 1
        sizes[len(match)] += 1
        for (x, y), (u, v) in combinations(match.items(), 2):
            assert v not in rows[x] or y not in rows[u]
            tests += 1
    assert max(count.values()) == 1 and len(count) == sum(map(len, rows))
    s = Counter(y for row in rows for y in row)
    assert all(s.values()) and len(s) == n
    assert Counter(s.values()) == sizes
    return len(count), tests


def tournaments(m):
    h = (2*m+1)//3
    target = Fraction(3*h*(h+1), 6*h+2-2*m)
    weights = {h: 1-(target-h), h+1: target-h}
    ratios = {size: fraction / perm(m, size)
              for size, fraction in weights.items() if fraction}
    n = lcm(*(value.denominator for value in ratios.values()))
    rows = [{} for _ in range(m)]
    requests = defaultdict(lambda: defaultdict(list))
    matches = []
    for u, ratio in ratios.items():
        modulus = u if u % 2 else u+1
        for order in permutations(range(m), u):
            for _ in range(int(n*ratio)):
                color = len(matches)
                matches.append({})
                for i, x in enumerate(order):
                    missing = frozenset(z for j, z in enumerate(order)
                                        if 1 <= (j-i) % modulus <= modulus//2)
                    requests[missing][x].append(color)
    column = 0
    for missing, groups in requests.items():
        assert set(groups) == set(range(m)).difference(missing)
        multiplicities = {len(g) for g in groups.values()}
        assert len(multiplicities) == 1
        for x, group in groups.items():
            for y, c in enumerate(group, column):
                assert y not in rows[x] and x not in matches[c]
                rows[x][y] = c
                matches[c][x] = y
        column += multiplicities.pop()
    e, tests = verify(rows, n, matches)
    assert column == n and Fraction(e, n) == target
    print("tournaments", m, n, e, tests, target)


def ternary(k):
    def entry(i, j):
        if i == j:
            return -1
        if i//12 != j//12 or i % 12 == 0 or j % 12 == 0:
            return 1 if i < j else -1
        return 1 if (j-i) % 11 in {1, 3, 4, 5, 9} else -1
    vectors = [tuple(entry(i, j) for j in range(k)) for i in range(k)]

    def add(w, b, v):
        return tuple((z+b*t) % 3 for z, t in zip(w, v))
    # Enumerate the actual span, independently of its asserted dimension.
    span = {(0,)*k}
    for v in vectors:
        span.update({add(w, b, v) for w, b in product(span, (1, 2))})
    words = sorted(span)
    n = len(words)
    if k % 12 == 0:
        assert n*n == 3**k
    labels = {w: i for i, w in enumerate(words)}
    rows = [{} for _ in range(3*k)]
    matches = []
    for c, w in enumerate(words):
        match = {}
        for i, b in product(range(k), (1, 2)):
            x = 3*i + (w[i]+b) % 3
            y = labels[add(w, b, vectors[i])]
            assert y not in rows[x] and x not in match
            rows[x][y] = c
            match[x] = y
        matches.append(match)
    e, tests = verify(rows, n, matches)
    assert e == 2*k*n
    for x, row in enumerate(rows):
        assert len(row) == 2*n//3
        assert all((y in row) == (words[y][x//3] != x % 3) for y in range(n))
    print("ternary", 3*k, n, e, tests, Fraction(e, n))


if __name__ == "__main__":
    for height in range(1, 8):
        tournaments(height)
    for k in (1, 2, 3, 4, 12):
        ternary(k)
