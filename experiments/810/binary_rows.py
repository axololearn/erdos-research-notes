"""Friesen–Theis generators and a separate check of all repeated-colour pairs."""
from itertools import combinations, product
from collections import Counter

if not __debug__:
    raise RuntimeError("Use Python with assertions enabled")


def factors(s):
    n = s*s-s+1
    f = [1]+[0]*(s-1)
    for j in range(n):
        f.append(f[j] ^ f[j+1])
    assert f[n:] == f[:s]
    # The first s rows form a basis. Extend the coefficient vector by recursion.
    a = [1 << j for j in range(s)]
    for j in range(n-s):
        a.append(a[j] ^ a[j+1])
    v = [sum(f[(j-i) % n] << j for j in range(s)) for i in range(n)]
    for i, j in product(range(n), repeat=2):
        assert (a[i] & v[j]).bit_count() % 2 == f[(i-j) % n]
        assert f[(i-j) % n]*f[(j-i) % n] == int(i == j)
    return a, v


def example(t, s, r):
    assert r >= s*t
    a, v = factors(s)
    n = 1 << r
    count = 1 << t
    shifts = []
    form = []
    for I in product(range(len(v)), repeat=t):
        shifts.append(sum(v[i] << (s*j) for j, i in enumerate(I)))
        form.append([a[i] << (s*j) for j, i in enumerate(I)])
    assert len(set(shifts)) == len(shifts)

    def value(i, x):
        return sum(((u & x).bit_count() % 2) << j for j, u in enumerate(form[i]))

    rows = [dict() for _ in range(len(shifts)*count)]
    matches = []
    for c in range(n):
        edges = [(i*count+value(i, c), c ^ w) for i, w in enumerate(shifts)]
        assert len(set(y for x, y in edges)) == len(edges)
        for x, y in edges:
            assert y not in rows[x]
            rows[x][y] = c
        matches.append(edges)
    for x, row in enumerate(rows):
        assert len(row) == len(set(row.values())) == n//count
        i, b = divmod(x, count)
        for y in range(n):
            assert (y in row) == (value(i, y) == b ^ (count-1))
    hist = Counter()
    for edges in matches:
        for (x, y), (u, v) in combinations(edges, 2):
            hist[int(y in rows[u])+int(v in rows[x])] += 1
    assert hist[2] == 0
    print(t, s, r, len(rows), n, n*len(shifts), sorted(hist.items()))


if __name__ == "__main__":
    for params in [(1, 3, 3), (1, 5, 5), (1, 5, 7), (2, 3, 6), (2, 3, 7)]:
        example(*params)
