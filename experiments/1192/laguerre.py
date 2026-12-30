"""Rational controls for flujo.md and mitad.md. No external libraries."""
from fractions import Fraction as F
from math import factorial, comb


def laguerre(r):
    b, e = r // 2, r % 2
    # In ascending order, as in the Wick expansion.
    def poly(j):
        return [(-1)**l * comb(j + e, l) * comb(j, l) * factorial(l)
                for l in range(j, -1, -1)]

    p = poly(b)
    c = poly(b - 1) + [0, 0]
    assert [0] + p == [x + (r + 1) * y + b * (b + e) * z
                       for x, y, z in zip(poly(b + 1), p + [0], c)]
    for j in range(b):
        assert (j + 1)*(j + e + 1)*p[j+1] + (b-j)*p[j] == 0
    if r <= 100:
        def moment(j):
            return sum(x*y*factorial(u+v+e+j) for u,x in enumerate(p)
                       for v,y in enumerate(p))
        scale = factorial(b) * factorial(b+e)
        assert moment(0) == scale and moment(1) == (r+1)*scale
        v = b*(b+e)+(b+1)*(b+1+e)
        assert moment(2) == ((r+1)**2+v)*scale


def flow():
    eps = F(1, 10**4)
    assert 2*(F(2,3)**6 + F(5,8)**6) < F(3,10)
    assert F(1,960) - 4*eps**2 > F(1,32)**2
    assert 1-1280*eps-F(3,10) > F(1,2)
    assert eps**2/3600 > F(1,10**12)
    for r in range(2,501):
        laguerre(r)
        if r < 32:
            assert F(2,15*comb(r,r//2)) > F(1,10**12)
            continue
        v = F(r*r+2*r+2-(r%2)**2,2)
        assert v <= F(54,100)*r*r
        assert 1 - v/(F(7*r,8)-1)**2 > F(1,5)
        assert (F(r,2)-1)*(F(r,2)-6) >= F(3*r,8)**2
        assert (F(r-2,r)**(3*r))*5**4 > 1
        assert 3*r//4 - (r+1)//2 + 1 >= F(r,5)
    print("Laguerre 2..500, integrated moments 2..100, finite bounds OK")


def forbidden_edges():
    # First forbidden edge counts. Check both sides by summing over partial
    # matchings avoiding the two crossed rectangles.
    def count(n,h):
        return comb(n,h)**2 * factorial(h) if h<=n else 0
    for r in range(2,81):
        a,b=(r+1)//2,r//2
        for m in range(1,r+1):
            avoid = sum(count(a,l)*count(b,m-l) for l in range(m+1))
            assert r*r*avoid <= (r*r-2*a*b)*count(r,m)
            assert 3*avoid <= 2*count(r,m)
    print("Partial matchings 2..80 OK")


if __name__=="__main__":
    flow()
    forbidden_edges()
