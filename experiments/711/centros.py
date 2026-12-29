"""Controles finitos de las dos cribas de centros y del momento de inversos."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, isqrt, lcm, prod

if not __debug__:
    raise RuntimeError("Se necesitan las aserciones")


def prime(n):
    return n >= 2 and all(n % i for i in range(2, isqrt(n) + 1))


def mu(d):
    if any(d % (i * i) == 0 for i in range(2, isqrt(d) + 1)):
        return 0
    return (-1) ** sum(d % p == 0 and prime(p) for p in range(2, d + 1))


def phi(d):
    return sum(gcd(i, d) == 1 for i in range(1, d + 1))


def sieve(z):
    I = range(1, z + 1)
    G = sum(Fraction(mu(r)**2, phi(r)) for r in I)
    y = {r: Fraction(mu(r), phi(r)) / G for r in I}
    lam = {d: d * sum(mu(r // d) * y[r] for r in I if r % d == 0) for d in I}
    assert lam[1] == 1
    assert all(abs(lam[d]) <= d for d in I)
    assert all(sum(lam[d] / d for d in I if d % r == 0) == y[r] for r in I)
    principal = sum(lam[d] * lam[e] / lcm(d, e) for d in I for e in I)
    assert principal == 1 / G
    return lam


def check_band(n, p, tmax, z):
    assert prime(p) and n // 2 < p <= n and tmax < p and z * z < p
    lam = sieve(z)
    co = Counter()
    for d, e in product(lam, repeat=2):
        co[lcm(d, e)] += lam[d] * lam[e]
    best = 0
    for a in range(1, p):
        numbers = []
        for t in range(1, tmax + 1):
            b = a * pow(t, -1, p) % p
            u = b if b > n // 2 else b + p
            if u <= n:
                numbers.append(u)
        count = sum(prime(u) for u in numbers)
        best = max(best, count)
        square = sum(sum(v for d, v in lam.items() if u % d == 0)**2 for u in numbers)
        weighted = 0
        for d, coeff in co.items():
            r = {(u % p) for u in range(n // (2 * d) + 1, n // d + 1)}
            observed = sum(a * pow(d * t, -1, p) % p in r for t in range(1, tmax + 1))
            assert observed == sum(u % d == 0 for u in numbers)
            weighted += coeff * observed
        assert count <= square == weighted
    print("Banda", n, p, tmax, z, "clases", p - 1, "máximo", best)
    return best


def powerful(a):
    return all(a % p or a % (p * p) == 0 for p in range(2, a + 1) if prime(p))


def check_moment(n, tmax, s):
    ps = [p for p in range(n // 2 + 1, n + 1) if prime(p)]
    assert min(ps) > tmax
    tables = {p: Counter() for p in ps}
    parts = []
    for t in product(range(1, tmax + 1), repeat=s):
        x = sum(Fraction(1, i) for i in t)
        parts.append((x, prod(t)))
        for p in ps:
            r = sum(pow(i, -1, p) for i in t) % p
            tables[p][r] += 1
    exact = modular = 0
    powerful_cache = {}
    for (x, a), (y, b) in product(parts, repeat=2):
        if x == y:
            if a * b not in powerful_cache:
                powerful_cache[a * b] = powerful(a * b)
            assert powerful_cache[a * b]
            exact += 1
        else:
            num = (x - y) * a * b
            assert num.denominator == 1 and abs(num) <= 2 * s * tmax**(2 * s - 1)
            modular += sum(p for p in ps if num.numerator % p == 0)
    combined = sum(p * sum(w * w for w in table.values()) for p, table in tables.items())
    assert combined == sum(ps) * exact + modular
    print("Momento", n, tmax, s, "racionales", exact, "resto ponderado", modular, "total", combined)
    return exact, modular, combined


if __name__ == "__main__":
    assert check_band(127, 103, 25, 7) == 6
    assert check_band(521, 389, 32, 10) == 9
    assert check_moment(53, 6, 3) == (1368, 154608, 539016)
