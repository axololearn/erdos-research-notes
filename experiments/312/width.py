"""Exact small cases for the median and separation claims in proyecciones."""
from fractions import Fraction as Q
from itertools import product

PRIMES = (11, 13, 17, 19, 23, 29)
CAPACITY = tuple(Q(p-1, p) for p in PRIMES)
EPS = Q(1, 12000)


def extreme(r, total, high):
    value = Q()
    for v, w in sorted(zip(r, CAPACITY), reverse=high):
        y = min(w, total)
        value += y * v
        total -= y
    assert not total
    return value


def width(a):
    r = tuple(p * v for p, v in zip(PRIMES, a))
    # All relevant forms have positive coordinates. Both extrema
    # use a boundary value of the total in [1-EPS,1].
    assert min(r) >= 0
    return extreme(r, Q(1), True) - extreme(r, 1-EPS, False)


def main():
    rep = {}
    for h0 in range(1, 60001):
        a = tuple((2*h0+p)//(2*p) for p in PRIMES)
        if a in rep or not any(a):
            continue
        r = sorted(u*p for u,p in zip(a,PRIMES))
        h = r[2]
        if not h or max(r)-min(r) >= 10:
            continue
        H = width(a)
        if H >= 5:
            continue
        assert h <= H / EPS and h > H
        for v, p, m in zip(a, PRIMES, CAPACITY):
            assert abs(h-p*v) * m <= H
            assert v == (2*h+p)//(2*p)
        rep[a] = h, H
    best = sorted((H,h,a) for a,(h,H) in rep.items())
    print(len(rep), best[:3])
    assert best
    checked = 0
    for (H,h,a),(J,j,b) in product(best,repeat=2):
        if a == b or H+J > 10:
            continue
        # General triangle bound before using a budget of x/4.
        for u, v, p, m in zip(a,b,PRIMES,CAPACITY):
            if u != v:
                assert abs(h-j) >= p - (H+J)/m
                checked += 1
    print("separations", checked)


if __name__ == "__main__":
    main()
