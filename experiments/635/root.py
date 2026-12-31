"""Finite stress tests of the two marker identities in raiz.md.

We do not assume that all the tested vertices can be used together in an
independent set. The scale parameters are test grids, not asymptotic claims.
"""
from fractions import Fraction
from itertools import product
from math import gcd


def extra(D, F, m):
    e = 1 if (D+1) % 3 == 0 else -1
    u = m
    r = 3
    while u % 3 == 0:
        u //= 3
        r *= 3
    w = (D+e)*m
    assert w % r == 0
    s = w//r
    z = F*w-s
    assert s >= 2 and z % s == 0 and z % 2 == 1
    return z


def rectangles(k):
    parts = [2**i for i in range(k-3, k+4)]
    values = {}
    for D, F, m in product(parts, parts, range(1, 82, 2)):
        if D == F:
            continue
        z = extra(D, F, m)
        assert z not in values
        assert all(z % (E+e) for E in parts for e in (-1, 1))
        values[z] = (D, F, m)
    print("rectangles", k, "ordered pairs and multipliers", len(values))


def common(k, a, b):
    # Test all terminal collisions of bounded common ratio, not just
    # those imposed by the defining approximation.
    parts = [2**i for i in range(k-8, k+9)]
    N = 2**(2*k)*a//b
    answers = set()
    pairs = []
    for D, F, e in product(parts, parts, (-1, 1)):
        if F+e == D-1:
            continue
        g = gcd(D-1, F+e)
        step = (F+e)//g
        for m in range(1, 8*g, 2):
            w, v = m*step, m*((D-1)//g)
            if not D*w <= N < (D+1)*w or F*v > N:
                continue
            z = (D-1)*w
            assert z == (F+e)*v
            assert (F+1)*v <= N
            pair = (D*w, F*v)
            if max(pair) % abs(pair[0]-pair[1]) == 0:
                continue
            answers.add(Fraction(D*F*m, g))
            pairs.append(pair)
    assert answers <= {Fraction(2**(2*k)*a, b)}
    print("rational", k, a, b, "pairs", len(pairs),
          "approximations", len(answers))


if __name__ == "__main__":
    for k in (40, 80, 160):
        rectangles(k)
        for a, b in ((1, 1), (1, 3), (1, 7), (3, 5), (5, 1)):
            common(k, a, b)
