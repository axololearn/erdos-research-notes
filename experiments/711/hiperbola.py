"""Rectas de la hipérbola. Control exacto sobre familias finitas."""

from math import gcd, isqrt

if not __debug__:
    raise RuntimeError("El ensayo requiere aserciones")


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def check(D, L, lo, hi):
    pairs = [(d, D // d) for d in range(lo, hi + 1)
             if D % d == 0 and gcd(d, D // d) == 1]
    J = len(pairs)
    R = next(r for r in range(2, D + 2)
             if len({d % r for d, _ in pairs}) == J)
    W = 100 * R * L**2 * D
    N = W + W // 3
    n = N + 3 * R * L * D
    rows = {}
    layers = [set() for _ in range(L)]
    for d, e in pairs:
        for x in range(d):
            for y in range(L * e):
                b = x + R * x * y
                p = N + d + R * (e * x + d * y)
                assert p not in rows and 0 <= b < p and n < 2 * p <= 2 * n
                rows[p] = b
                assert list(range(b, L * N, p)) == [b + t * p for t in range(L)]
                for t in range(L):
                    X, Y = x + t * d, y + t * e
                    z = N * t + X + R * (X * Y - D * t**2)
                    assert z == b + t * p and N * t <= z < N * (t + 1)
                    layers[t].add(z)
    assert len(rows) == J * L * D
    A = max(d for d, _ in pairs)
    B = max(e for _, e in pairs)
    assert all(len(layer) <= 2 * L**2 * A * B for layer in layers)
    print(D, L, J, R, len(rows), sum(map(prime, rows)), list(map(len, layers)))


if __name__ == "__main__":
    check(210, 3, 5, 42)
    check(180, 5, 1, 45)
