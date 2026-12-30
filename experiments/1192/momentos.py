"""Comprobaciones racionales de radial §6, órdenes §§2–5 y ajuste §4."""
from fractions import Fraction as F
from math import comb, factorial as fac
from functools import lru_cache


def radial():
    c, d = F(21, 50), F(61, 600)
    e = d / 16
    h = c - 1 / (3 * (1+e))
    b = c*c - 2*c/(3*(1+e)) + (2+4*e)/3 - 2/(9*(1+e)**2)
    l2, l3 = (c-F(1,3))**2 + F(1,6), (c-F(1,3))**2 + F(1,9)
    rem = F(15271187, 168750000)
    D = (1+e)*(2*b*b+4*b*h*h) + rem*(4+d) - 4*l2*l2 - 36*l3*l3/(6+d)
    margin = (F(2,9)-d*l3)**2 - d*D
    assert margin > F(44,100000)
    print("radial", float(D), float(margin))


@lru_cache(None)
def C(k, j):
    return 0 if k < j or j < 0 else comb(k,j)**2 * fac(k-j)


def coefficients(r):
    a, b = (r+1)//2, r//2
    p = [(-1)**l * comb(a,l) * comb(b,l) * fac(l) for l in range(b+1)]
    pp = [sum(p[i]*p[n-i] for i in range(max(0,n-b),min(b,n)+1))
          for n in range(2*b+1)]
    for j in range(r+1):
        U = sum(pl*C(r-l,j) for l,pl in enumerate(pp))
        assert U == sum(C(a,i)*C(b,j-i) for i in range(a+1))
        T = sum(pl*F(r,r-l)*C(r-l,j) for l,pl in enumerate(p))
        S = sum(pl*C(r-l,j) for l,pl in enumerate(p))
        W = sum(pl*C(r-1-l,j) for l,pl in enumerate(p))
        assert 0 <= U <= C(r,j) and 0 <= T <= C(r,j)
        assert 0 <= S <= C(r,j) and 0 <= W <= C(r-1,j)
        if j == 0:
            assert U == S == fac(a)*fac(b) and T == W == 0


def bound(r, tail=False):
    t = F(19,15)
    h = 1 + (t-1)**2
    A = t**4 - 4*t**3 + 8*t*t + 4*(t*t - 6*t) + 24
    assert A == F(369481,50625)
    x = F(1, comb(r,r//2))
    e = x*x/15
    B, g = 1 + (t-1)**2/r + 7*e, t-1+e
    D = (1+e)*(F(2*r,r-1)*B**2 + 4*B*g**2 + g**4)
    G = ((r-1)*h+1)**2/(r*(r-1))
    R = A + D - h*h + 2*A*e - (h*h if tail else G + (A-2*h)*x)
    assert R < F(15,2)
    print(r, "cola" if tail else "", float(R))


if __name__ == "__main__":
    radial()
    for r in range(2,14):
        bound(r)
    bound(14, tail=True)
    for r in range(2,81):
        coefficients(r)
    print("coeficientes 2..80 correctos")
