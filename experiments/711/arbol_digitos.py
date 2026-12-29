"""Enumeración de todas las traslaciones de prefijos y óptimo entero para techos pequeños."""

from fractions import Fraction
from functools import cache
from itertools import product
from math import isqrt

if not __debug__:
    raise RuntimeError("Se necesitan las comprobaciones con assert")


@cache
def density(p, j):
    if j == 0:
        return Fraction(1)
    prev = density(p, j-1)
    return prev - Fraction(p-1, 2*p) * prev**2


def exhaustive(p):
    q = p*p
    counts = [[0]*q for _ in range(q)]
    for c in product(range(p), repeat=p+1):
        values = [a*a + c[0] + p*(b*b + c[1+a])
                  for b in range(p) for a in range(p)]
        for t, row in enumerate(counts):
            for y in {(v + t*u) % q for u, v in enumerate(values)}:
                row[y] += 1
    total = p**(p+1)
    expected = density(p, 2)
    assert all(v == expected*total for row in counts for v in row)
    print("primo, árboles, ocupaciones en (t,y), densidad", p, total,
          counts[0][0], expected)


def factor(m):
    powers = []
    for p in range(3, isqrt(m)+1, 2):
        j = 0
        while m % p == 0:
            j += 1
            m //= p
        if j:
            powers.append((p, j))
    if m > 1:
        powers.append((m, 1))
    return powers


def optimum(Q):
    best = [(Fraction(1), 1)]*4
    for m in range(3, Q+1, 2):
        powers = factor(m)
        jmax = max(j for _, j in powers)
        val = Fraction(1)
        for p, j in powers:
            val *= density(p, j)
        for i, cap in enumerate([1, 2, 3, None]):
            if cap is None or jmax <= cap:
                best[i] = min(best[i], (val, m))
    assert all(a >= b for (a, _), (b, _) in zip(best, best[1:]))
    print("techo, óptimos por exponentes 1, 2, 3 y sin límite", Q,
          [(m, str(val)) for val, m in best])


if __name__ == "__main__":
    for p in (3, 5):
        exhaustive(p)
    for Q in (10**3, 10**4, 10**5):
        optimum(Q)
