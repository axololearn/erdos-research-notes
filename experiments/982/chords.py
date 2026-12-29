"""Check the angular certificates with integer endpoints. Python 3.10+."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import accumulate
from math import gcd, isqrt, factorial
from pathlib import Path
import sys

Q = 10**14
PI = F(3141592653589793238,10**18)


def atan_part(h,n):
    return sum(F((-1)**i, (2*i+1)*h**(2*i+1)) for i in range(n))


def verify_pi():
    # Machin's identity and consecutive partial sums.
    lo = 16*atan_part(5,18)-4*atan_part(239,19)
    hi = 16*atan_part(5,19)-4*atan_part(239,18)
    assert PI < lo < hi < PI+F(1,10**18)


@lru_cache(None)
def cosine(t):
    assert 0 <= t <= F(1,2)
    x = 2*t*PI
    term = y = F(1)
    for i in range(1,21):
        term *= -x*x / ((2*i)*(2*i-1))
        y += term
    assert Q*(F(1,10**18)+F(4**41, factorial(41))) < 1
    z = y*Q
    f = z.numerator//z.denominator
    return f-1, f+2


@lru_cache(None)
def roots(m,h,k):
    # r^2 - 2r cos(2 pi h/m) + 2 cos(2 pi k/m) - 1
    u,v = cosine(F(h,m))
    if h == k:  # remove the forbidden root r=1
        return ((2*u-Q,2*v-Q),)
    b,c = cosine(F(k,m))
    x = 0 if u <= 0 <= v else min(u*u,v*v)
    low = x+Q*Q-2*Q*c
    high = max(u*u,v*v)+Q*Q-2*Q*b
    if high < 0:
        return ()
    i,j = isqrt(max(0,low)),isqrt(high)+1
    return ((u-j,v-i),(u+i,v+j))


def canonical(g):
    d = gcd(*g)
    g = tuple(x//d for x in g)
    return min(t[i:]+t[:i] for t in (g,g[::-1]) for i in range(len(g)) if t[i]==min(t))


def gap_tuple(B,m):
    x = sorted(B)
    assert x[0]==0
    return canonical(tuple(v-u for u,v in zip(x,x[1:]+[m])))


def sep(i,j,m):
    v = abs(i-j)
    return min(v,m-v)


def angles(g):
    # Express all original vertices at even indices on a doubled grid.
    m = 2*sum(g)
    A = tuple(2*z for z in accumulate((0,)+g[:-1]))
    assert 2*max(g)<sum(g)
    arcs = {a:frozenset(sep(a,b,m) for b in A if a!=b) for a in A}
    assert all(len(row)<=10 for row in arcs.values())
    other = [j for j in range(m) if j not in A and len({sep(j,a,m) for a in A})<=10]
    return m,A,arcs,other


def extensions(g):
    m,A,arcs,other = angles(g)
    for j in other:
        if all(len(arcs[a])<10 or sep(j,a,m) in arcs[a] for a in A):
            yield gap_tuple(A+(j,),m)


def bound(g):
    m,A,arcs,other = angles(g)
    a,s = len(A),22-len(A)
    N = sum(10-len(row) for row in arcs.values())
    H = a*s-N-min(s*(s-1),(s*(s-1)+N)//2)
    # Inscribed disk of the circular subset.
    lower = cosine(F(max(g),sum(g)*2))[0]
    scores = []
    for j in other:
        intervals = []
        for p in A:
            h = sep(j,p,m)
            for k in arcs[p]:
                for l,r in roots(m,h,k):
                    if r>=lower:
                        intervals.append((l,r,p))
        # A common true radius belongs to a single connected component.
        score = 0
        end = None
        for l,r,p in sorted(intervals):
            if end is None or l>end:
                end,seen = r,set()
            end = max(end,r)
            seen.add(p)
            score = max(score,len(seen))
        scores.append(score)
    top = sum(sorted(scores,reverse=True)[:s])
    return H-top


def main(path):
    verify_pi()
    G = set()
    for row in Path(path).read_text().splitlines():
        *g,m = map(int,row.split())
        assert len(g)==16 and sum(g)==m and min(g)>0 and canonical(tuple(g))==tuple(g)
        G.add(tuple(g))
    assert len(G)==9301
    for a in range(16,22):
        assert G
        z = Counter(bound(g) for g in G)
        print(a,len(G),max(map(sum,G)),min(z),z[min(z)],flush=True)
        assert min(z)>0
        G = {q for g in G for q in extensions(g)}
    assert not G

if __name__ == '__main__':
    main(sys.argv[1])
