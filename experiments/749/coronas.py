"""Finite Gaussian product examples and exact bounds on center displacement."""
from fractions import Fraction
from itertools import product
from math import prod


def mul(x, y):
    a, b = x
    c, d = y
    return a*c-b*d, a*d+b*c


def check(k, a, q):
    v = ((-1)**(k//2)*a) % q + q
    points = []
    for signs in product((-1, 1), repeat=k):
        if prod(signs) != 1:
            continue
        z = v, v
        for j, s in enumerate(signs):
            z = mul(z, (q*2**j, s))
        assert min(z) > a and all((x-a) % q == 0 for x in z)
        points.append(tuple((x-a)//q for x in z))
    assert len(set(points)) == len(points) == 2**(k-1)
    assert len({(q*m+a)**2+(q*n+a)**2 for m,n in points}) == 1
    sums = [m+n for m,n in points]
    spread = max(sums)-min(sums)
    delta = Fraction(1, 2*spread)
    u = Fraction(a, q)+delta
    values = [(m+u)**2+(n+u)**2 for m,n in points]
    assert max(values)-min(values) == 1
    return len(points), Fraction(spread,q**(k-2))


if __name__ == '__main__':
    for k in (4,6,8,10):
        for q in (121, 1089, 9801):
            count, ratio = check(k, 4*q//11, q)
            print("factors", k, "q", q, "points", count, "normalized spread", ratio)
