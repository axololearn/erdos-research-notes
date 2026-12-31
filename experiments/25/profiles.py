"""Exact checks of two finite steps of profiles and capacity. No dependencies."""
from fractions import Fraction as F
from itertools import combinations, product
from math import prod

def subsets(S):
    for j in range(len(S)+1):
        yield from combinations(S,j)

def checks(p,r,k):
    lists=list(combinations(range(p),r))
    z=F(1,4)
    mean=1-(1-z)*F(r,p)
    weights=[F(1,1+i) for i in range(k)]
    cases=0
    for J in subsets(range(k)):
        x=sum(prod(z if i in L else 1 for i in J) for L in lists)/F(len(lists))
        assert x<=mean**len(J)
        cases+=1
    mixed=sum(prod(1+weights[i]*(z if i in L else 1) for i in range(k))
              for L in lists)/F(len(lists))
    assert mixed<=prod(1+t*mean for t in weights)
    return cases

def band(primes,rs,H):
    a=[F(r,p) for p,r in zip(primes,rs)]
    p=[F(1)]
    for b in a:
        p=[u*(1-b)+v*b for u,v in zip(p+[0],[0]+p)]
    T=[sum(p[i:]) for i in range(len(p)+2)]
    ell=max(i for i,t in enumerate(T) if t*H>=1)
    w=sum(b/(1-b) for b in a)
    for i in range(len(p)):
        assert (i+1)*T[i+1]<=w*T[i]
    for d in range(ell+1):
        r=w/(ell-d+1)
        assert H*T[ell-d]*r**d>=1
        assert H*T[min(len(p),ell+d+1)]<=r**d
    return ell+1

if __name__=='__main__':
    print("mixed",sum(checks(p,r,k) for p in (3,5,7,11) for r in (1,2)
                    for k in range(1,p+1)))
    print("tails",sum(band((3,5,7,11,13,17),rs,H)
                    for rs in product((1,2),repeat=6) for H in (1,3,10,100,1000,10000)))
