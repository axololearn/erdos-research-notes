"""Exact checks for the local inequalities in doce.md and the K6 observation."""
from fractions import Fraction as F
from itertools import combinations
from math import comb


def matchings(V):
    if not V:
        yield frozenset()
    else:
        i = min(V)
        for j in sorted(V-{i}):
            for rest in matchings(V-{i,j}):
                yield rest | {(i,j)}


def k6():
    factors = list(matchings(set(range(6))))
    factorizations = [frozenset(S) for S in combinations(factors,5)
                      if len(frozenset().union(*S))==15]
    assert len(factors)==15 and len(factorizations)==6
    assert all(len(a&b)==1 for a,b in combinations(factorizations,2))
    print("K6 matchings, factorizations:",len(factors),len(factorizations))
    for b in (6,8,10,12):
        r=18-b
        assert (b*(b-6)+r*(r-6)-b*r)==(0 if 6 in (r,b) else -24)
    assert all(a*(19-a)<6*19 for a in range(20))


def product(A,B):
    out=[0]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B):
            out[i+j]+=a*b
    return out


def linear():
    lo=F(1,100)
    hi=F(1337,10000)
    cubic=lambda t:F(1,6)-2*t+F(11,2)*t*t+t*t*t
    assert cubic(hi)<0 and cubic(F(1,6))<0
    assert all(3-25*y+36*y*y<0 for y in (F(1,6),F(1,2)))
    B2=[35,280,-63]
    B1=[6,-249,466,-27]
    B0=[0,14,-28,-42]
    P=[-n for n in product(B1,B1)]
    for i,n in enumerate(product(B0,B2)):
        P[i]+=4*n
    assert P==[-36,4948,-55833,191624,-270586,35748,-729]
    evaluate=lambda x:sum(t*x**i for i,t in enumerate(P))
    assert evaluate(lo)>8 and evaluate(hi)>F(1,2)
    # t=(y-lo)/(hi-lo). Coefficients of t^j * (1-t)^(6-j) in 10^24 P(y).
    for j in range(7):
        v=10**24*sum(
            p*sum(comb(i,k)*lo**(i-k)*hi**k*comb(6-i,j-k)
                  for k in range(max(0,j+i-6),min(i,j)+1)) for i,p in enumerate(P))
        assert v>0 and v.denominator==1
        print("coefficient",j,v)


if __name__=="__main__":
    k6()
    linear()
