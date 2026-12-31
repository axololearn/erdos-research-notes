"""An exact check of a two-terminal path in the first choices of option I."""
from itertools import combinations
from math import isqrt


def prime(n):
    return n >= 2 and all(n % d != 0 for d in range(2, isqrt(n) + 1))


def odd(n):
    return n // (n & -n)


def verify():
    t, d, v = 2, 49, 3
    D = 2**d
    p, a = divmod(D - 1, 127)
    q, b = divmod(D + 1, 129)
    assert a == b == 0 and prime(p) and prime(q) and p != q
    x = D * v
    y, w = x - v + p, x + v + q
    N = max(y, w)
    assert 64 * N <= D**2 and min(p, q)**2 > N
    assert min(y + p, w + q) > N and x + v <= N
    rows = [x, y, w]
    assert all(odd(i) >= t and i % 2 == 0 for i in rows)
    assert all(abs(i - j) < t or i % abs(i - j) for i, j in combinations(rows, 2))
    assert len(set(rows)) == 3
    labels = [v, p, q]
    early = []
    for i, m in zip(rows, labels):
        assert m >= t and odd(i) % m == 0
        early.append({z for z in (i - m, i + m) if 1 <= z <= N})
    first = set.union(*early)
    assert len(first) == 2 and len(early[0]) == 2
    extras = {i - odd(i) for i in rows} - first
    assert len(extras) == 2
    chosen = [x - v, y - odd(y), w - q]
    assert len(set(chosen)) == len(rows)
    for i, z in zip(rows, chosen):
        assert z % 2 == 1 and 1 <= z <= N
        assert abs(i - z) >= t and i % abs(i - z) == 0
    print("N", N, "t", t, "D", D)
    print("rows", rows, "steps", labels)
    print("initial choices", [sorted(row) for row in early])
    print("new choices", sorted(extras))
    print("assignment", chosen)


if __name__ == "__main__":
    verify()
