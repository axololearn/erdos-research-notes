"""Exact checks of two identities in diferencias and of the Fourier grouping.

All arithmetic uses integers and fractions. The frequency projection for a
denominator d is represented by its rational pair kernel (Ramanujan sum).
"""
from fractions import Fraction as F
from itertools import product
from math import gcd, prod


def subsets(mask):
    sub=mask
    while True:
        yield sub
        if sub==0:
            return
        sub=(sub-1)&mask


def sections():
    # Three bits, unequal weights. Use a non-affine compactly supported cutoff.
    w=[sum((j+1) for j in range(3) if s>>j&1) for s in range(8)]
    def psi(t):
        return F(max(3-t,0)**2,9)
    M=[[sum((-1)**((R^t).bit_count())*psi(w[T]-w[t]) for t in subsets(R))
          if R&T==R else F(0) for T in range(8)] for R in range(8)]
    for T,J in product(range(8),repeat=2):
        assert sum(M[R][T] for R in subsets(J))==psi(w[T&~J])
    tests=0
    for mask in range(256):
        f=[(mask>>x)&1 for x in range(8)]
        xt=[[(-1)**((x&T).bit_count()) for T in range(8)] for x in range(8)]
        coeff=[F(sum(f[x]*xt[x][T] for x in range(8)),8) for T in range(8)]
        for x in range(8):
            vals=[sum(M[R][T]*coeff[T]*xt[x][T] for T in range(8))
                  for R in range(8)]
            for J in range(8):
                if all(f[x^z]==f[x] for z in subsets(7^J)):
                    assert sum(vals[R] for R in subsets(J))==f[x]
                    tests+=1
    return tests


def ram(L,x):
    # L a divisor of 30.
    return prod((p-1 if x%p==0 else -1) for p in (2,3,5) if L%p==0)


def denominators():
    tests=0
    for l in (1,2,3,5,6,10,15,30):
        for x,y in product(range(l),repeat=2):
            assert sum(ram(d,x-y) for d in range(1,l+1) if l%d==0)==(l if x==y else 0)
            tests+=1
        for k in range(3):
            v=[((i+2)**(k+1)%7)-3 for i in range(l)]
            norm=sum(v[x]*v[y]*ram(l,x-y) for x,y in product(range(l),repeat=2))
            assert 0<=norm<=l*sum(a*a for a in v)
    return tests

if __name__=='__main__':
    print("fibers",sections(),"pairs",denominators())
