"""Exact spot checks of the inverse branch calculation for problem 677.

Expand the squared product itself, independently of log-series recurrences.
"""
from fractions import Fraction as R


def series_product(k, b, y):
    """Return the product of (1-(1-b)Y)^2-b*r*t modulo t^5."""
    s = [1] + [(b - 1) * a for a in y]
    f = [sum(s[j] * s[i-j] for j in range(i+1)) for i in range(5)]
    p = [1, 0, 0, 0, 0]
    for offset in range(1-k, k, 2):
        fac = f[:]
        fac[1] -= b * R(offset**2, k**2)
        p = [sum(p[j] * fac[i-j] for j in range(i+1)) for i in range(5)]
    return p


def one(k, b):
    h = R(1, k**2)
    y = [0]*4
    lhs = series_product(k, R(1), y)
    for i in range(4):
        rhs = series_product(k, b, y)
        y[i] = (rhs[i+1] - lhs[i+1]) / (2*k*(1-b))
    assert lhs == series_product(k, b, y)
    a, c, e, f = y
    assert a == (1-h)/6 and abs(c) < 1
    u, w, r = 17-713*h, 63-567*h, 46+146*h
    F = -u*(1+b*b) + r*b
    G = ((121807*h*h-13118*h+175)*b**3 +
         (105449*h*h-20914*h+137)*b*b +
         (91841*h*h-5794*h-1375)*b + 138919*h*h-30638*h+583)
    L = 128543*h*h+2510*h-13
    Q = ((86848391*h**3-11423853*h*h+347781*h-2975)*b +
         57401315*h**3-20392209*h*h+1031097*h-10379)
    assert a*e-2*c*c == (h-1)**2*(4*h-1)*F / 170100
    assert a*a*f-5*c**3 == (h-1)**3*(4*h-1)*G / 24494400
    assert u*u*G-Q*F == 36*(9*h-1)*L*(w*b-u)
    assert abs(Q) <= 100000 and abs(L) >= R(1, 2)
    assert abs(F) >= R(1, 10**7) or abs(G) >= R(1, 10**5)


def main():
    assert R(1, 24)+(R(1, 3)+R(4, 5))/6 < R(1, 4)
    assert 2**22 < 7**8
    sizes = list(range(7, 23)) + [31, 64, 121]
    bs = [R(i, 16) for i in range(1, 16)] + [
        R(32849, 100000), R(34066, 100000), R(44165, 100000), 1-R(1, 10**12)]
    for k in sizes:
        for b in bs:
            one(k, b)
    print(len(sizes)*len(bs), "truncated products verified exactly")
    print("L at k = 15, 16")
    for k in (15, 16):
        h = R(1, k**2)
        print(k, 128543*h*h+2510*h-13)


if __name__ == "__main__":
    main()
