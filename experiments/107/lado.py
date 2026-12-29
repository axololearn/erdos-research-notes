"""Generate and check integer extremizers for notes/107/lado.md."""

from itertools import combinations, product
from math import comb


def sign(a, b, c):
    z = (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])
    assert z
    return z > 0


def verify_count(m):
    for v in range(2, m + 1):
        counts = []
        for s in range(v - 1, 0, -1):
            columns = [
                range(min(v - 1, m - 1 - j) + 1)
                for j in range(1, min(m - 2, m - s) + 1)
            ]
            c = sum(all(a >= b for a, b in zip(h, h[1:])) for h in product(*columns))
            target = sum(comb(m, i) - 1 for i in range(s, v))
            assert c <= target and (c == target) == (s == v - 1)
            counts.append(c)
        print("m", m, "v", v, counts)


def cuts(m, u, v, fixed=None):
    # Inorder list of (level, height) for all internal nodes of a binary tree.
    if min(u, v) == 1:
        return []
    if u + v <= m + 2:
        level = v - 1 if fixed is None else fixed
        a = cuts(m, u - 1, v, level)
        b = cuts(m, u, v - 1, level)
    else:
        level = m - 1
        a = cuts(m - 1, m + 2 - v, min(v, m - 1))
        b = cuts(m, u, v - 1)
    return a + [(level, 1 + max((height for _, height in a + b), default=0))] + b


def construct(m):
    edges = cuts(m, m, m)
    edges[-1] = (m - 1, edges[-1][1])
    x, y = 0, 0
    points = [(0, 0)]
    for level, height in edges:
        dx = 10000**height
        x += dx
        y += (100 * level + height) * dx
        points.append((x, y))
    shift = 10000 * x
    return [(i * i, -shift * (100 * i - 50)) for i in range(1, m + 1)] + [
        (x + shift, y) for x, y in points
    ]


def longest(points):
    # Fix left endpoint. DP along each possible last edge, both signs.
    n = len(points)
    answer = 0
    for a in range(n - 1):
        for s in (False, True):
            lengths = {}
            best = []
            for c in range(a + 1, n):
                lengths[a, c] = 1
                for b in range(a + 1, c):
                    lengths[b, c] = 1 + max(
                        (
                            lengths[i, b]
                            for i in range(a, b)
                            if lengths[i, b]
                            and sign(points[i], points[b], points[c]) == s
                        ),
                        default=-1,
                    )
                best.append(max(lengths[b, c] for b in range(a, c)))
            if not s:
                old = best
            else:
                answer = max(answer, max(x + y for x, y in zip(old, best)))
    return answer


def check(m):
    p = construct(m)
    assert len(p) == 2**m and all(a[0] < b[0] for a, b in zip(p, p[1:]))
    for a, b, c in combinations(p, 3):
        sign(a, b, c)
    poly = p[:m] + [p[-1]]
    assert all(sign(a, b, c) for a, b, c in combinations(poly, 3))
    groups = []
    for i in range(1, m):
        groups.extend([i] * (comb(m, i) - 1))
    interior = p[m:-1]
    assert len(groups) == len(interior)
    for t in interior:
        for a, b, c in [(p[0], p[m - 1], p[-1]), (p[m - 2], p[m - 1], p[-1])]:
            assert sign(a, b, t) and sign(b, c, t) and sign(c, a, t)
    for i, j in combinations(range(len(interior)), 2):
        a, b = interior[i], interior[j]
        misses = sign(a, b, p[-1]) == sign(a, b, p[m - 1])
        assert misses == (groups[i] != groups[j])
    q = longest(p)
    assert q == m + 1
    print(
        "points",
        len(p),
        "max convex",
        q,
        "maximum coordinate digits",
        max(len(str(abs(t))) for v in p for t in v),
    )


if __name__ == "__main__":
    for m in (5, 6):
        verify_count(m)
        check(m)
