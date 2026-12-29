"""Rigorous rational bounds for the five entropy estimates and list size."""
from fractions import Fraction as F


def log_bounds(x):
    # log x = 2 atanh((x-1)/(x+1)), after scaling to [1,2].
    assert x > 0
    s = 0
    while x < 1:
        x *= 2
        s -= 1
    while x > 2:
        x /= 2
        s += 1
    def series(y):
        t = (y-1)/(y+1)
        assert 0 <= t <= F(1, 3)
        a = 2*sum(t**j/j for j in range(1, 27, 2))
        return a, a + 2*t**27/(27*(1-t*t))
    a, b = series(x)
    c, d = series(F(2))
    return a + min(s*c, s*d), b + max(s*c, s*d)


def h(x, upper):
    return -x*log_bounds(x)[1-upper]-(1-x)*log_bounds(1-x)[1-upper]


def U(a):
    return h(a, 1) + (1-a)*log_bounds(F(2))[1]


def V(a, k):
    return a*h(k/a, 0)+(1-a)*h(k/(1-a), 0)+k*log_bounds(F(2))[0]


if not __debug__:
    raise SystemExit("Enable assertions")

x, y, z, w = map(lambda a: F(a, 100), (10, 25, 30, 60))
for k, limit in ((F(1, 100), F(996, 1000)), (F(509, 50000), F(994, 1000))):
    rates = [U(x), U(w), U(y)-V(x,k), U(z)-V(y,k), log_bounds(F(3))[1]-V(z,k)]
    for i, t in enumerate(rates):
        assert t < limit
        print(k, i+1, "rate < ", (t*10**7).__floor__()+1, "/ 10000000")
assert F(14142, 10000)**2 < 2
assert 4*k - (3+2*F(14142,10000))*k*k < F(40116, 10**6)
assert F(40120,10**6)*(1-F(1,10031)) > F(40116,10**6)
print("Overlap at most 10030.")
