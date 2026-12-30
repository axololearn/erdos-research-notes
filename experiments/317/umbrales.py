"""Rational checks of the three-height product and the printed thresholds."""
from fractions import Fraction as F
from itertools import product


def charge(a, b, c):
    zeros = 3*(not a) + 4*(not b) + 3*(not c)
    # Both signs for a pair and all four choices for the other two signs.
    pairs = sum(w * (u + s*v == 0)
                for u, v, w in ((a,b,5),(a,c,4),(b,c,5)) for s in (-1,1))
    triple = sum(a + s*b + t*c == 0 for s,t in product((-1,1), repeat=2))
    return zeros + pairs + 3*triple


def quadratic(x):
    return 36*x*x + 203*x - 203


def density(beta):
    return F(3,4) + F(4,5)*(F(7,8)-beta)*(F(85,2)-3/beta)


def check():
    first = min(charge(*t) for t in product(range(-1,2), repeat=3))
    incoming = min(charge(0,*t) - 3 for t in product(range(-1,2), repeat=2))
    second = min(charge(*t) for t in product(range(-3,4), repeat=3))
    print("local lower bounds", first, incoming, second)
    assert (first,incoming,second) == (14,11,3)
    left, right = F(".86676714"), F(".86676715")
    assert quadratic(left) < 0 < quadratic(right)
    print("threshold bracket",left,right)
    la, eta = F(".8669"), F("1.0001")
    r1, r2 = F("1.0374"), F("1.031")
    def step(t):
        return (F(79,2)-14*la-(33*la-3)/t)/(3*la)
    assert la*eta < F(".867")
    assert F(7,2)/la-3 < r1 and step(r1) < r2 and step(r2) < 1
    last = eta**2 * r1 * r2 / la
    assert last < F("1.235")
    print("window upper bound", last)
    for x, up in [(".867","1"),(".87",".90621"),(".8699",".90933")]:
        assert density(F(x)) < F(up)
        print("density",x,density(F(x)))


if __name__ == "__main__":
    check()
