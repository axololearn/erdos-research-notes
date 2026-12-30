"""Rational interval certificates for the maximum red degree argument."""
from fractions import Fraction as F


class I:
    def __init__(self, lo, hi=None):
        self.l = F(lo)
        self.r = F(hi if hi is not None else lo)

    def __neg__(self):
        return I(-self.r, -self.l)

    def __add__(self, other):
        o = interval(other)
        return I(self.l+o.l, self.r+o.r)

    __radd__ = __add__

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return other + (-self)

    def __mul__(self, other):
        o = interval(other)
        p = [a*b for a in (self.l, self.r) for b in (o.l, o.r)]
        return I(min(p), max(p))

    __rmul__ = __mul__

    def __truediv__(self, other):
        o = interval(other)
        assert o.l > 0
        return self * I(1/o.r, 1/o.l)

    def cap(self, x):
        return I(min(self.l, x), min(self.r, x))

    def split(self):
        m = (self.l + self.r)/2
        return I(self.l, m), I(m, self.r)


def interval(o):
    return o if isinstance(o, I) else I(o)


D = F(9, 50)


def exclude(y, t):
    if y.l > F(48, 100) and t.r < -F(11, 100):
        return True
    L = y*(1-3*y)/(1+y)
    if t.r < L.l:
        return True
    m = y.cap(D)
    if (D - (1-D)*y - 2*(1-y)*L + 3*((t-m)*L+t*m)).r < 0:
        return True
    H = y+t
    w = y-m
    b = 1-t
    A = 2*y*(1-y)-b*(D-t)
    if (2*H*H-H*w-A).r < 0:
        return True
    if (H*(H-w)-b*(w-D+t)).r < 0:
        return True
    if y.l >= D and (2*H*w*(H-w)-b*(A+H*w-2*H*(3*D-t))).r < 0:
        return True
    return False


def large(y, a):
    d = D*(1-a)
    if (3*d-y).r < 0:
        return True
    if ((1+y+a)*(y+d)-4*(1-y)*(y+a)).r < 0:
        return True
    return ((1+y-3*a)*(3*y-5*d)-4*(y-d)*(y+d)).l > 0


def small(y):
    L = y*(1-3*y)/(1+y)
    A = (1+D)*(1+y)*(1+y)/(2*(1-y)*(2-6*y))
    B = 1-D-2*y-A*(2+6*L)
    E = 6*A-(1+D)
    return B.l >= 0 or (8*E*A*L-B*B).l > 0


def check(test, *args, depth=0):
    if test(*args):
        return 1, depth
    assert depth < 60, (test, [(float(i.l), float(i.r)) for i in args])
    j = max(range(len(args)), key=lambda k: args[k].r - args[k].l)
    children = [check(test, *args[:j], c, *args[j+1:], depth=depth+1)
                for c in args[j].split()]
    return sum(n for n, h in children), max(h for n, h in children)


if __name__ == '__main__':
    print('small', check(small, I(0, '0.09')))
    print('large', check(large, I('0.48', '0.54'), I(0, F(1, 9))))
    print('exclude', check(exclude, I('0.09', '0.54'), I(-D, D)))
