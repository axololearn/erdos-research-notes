"""Exact sanity checks for the local density and spectral arguments."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb
import sys
from order14 import P, row, col

if not __debug__:
    raise SystemExit("Use Python without -O")

def small(n=3):
    # Up to relabelling colours by first use, enumerate all proper partial arrays.
    matrix = [[-1]*n for _ in range(n)]
    def fill(i,used):
        if i==n*n:
            yield tuple(tuple(r) for r in matrix)
            return
        x,y=divmod(i,n)
        yield from fill(i+1,used)
        for c in range(min(n,used+1)):
            if c in matrix[x][:y] or any(matrix[u][y]==c for u in range(x)):
                continue
            if any(matrix[u][v]==c and matrix[x][v]>=0 and matrix[u][y]>=0
                   or matrix[u][y]==matrix[x][v]>=0 and matrix[u][v]>=0
                   for u in range(x) for v in range(y)):
                continue
            matrix[x][y]=c
            yield from fill(i+1,max(used,c+1))
            matrix[x][y]=-1
    yield from fill(0,0)

def spectral(M):
    n = len(M)
    cells = list(product(range(n), repeat=2))
    edges = [(x,y) for x,y in cells if M[x][y]>=0]
    A = set(edges)
    a = len(A)
    D=T=quad=ones=0
    for x,y in cells:
        for u,v in cells:
            if M[x][v]<0 or M[x][v]!=M[u][y]:
                continue
            D+=1
            c,b=(x,y) in A,(u,v) in A
            T+=c
            quad+=(2*c-1)*(2*b-1)
            ones+=c*b
            assert not (c and b) or (x,y)==(u,v)
    counts=[sum(M[x][y]==i for x,y in A) for i in range(n)]
    direct=sum(len(set(M[x])&{M[u][y] for u in range(n)}-{-1}) for x,y in A)
    assert direct==T and D==sum(m*m for m in counts)
    assert ones==a and quad==4*a-4*T+D
    return (a,D,T,quad)

def group(M,X):
    # Check (4), (6) and the expected second moment used in (8), for one group.
    n,a=len(M),len(X)
    r=n//a
    L=range(n)
    cnt=[sum(M[x][y]>=0 for x in X) for y in L]
    d=[max(0,2*t-a) for t in cnt]  # 2a times the excess
    U,V=[],[]
    for i in L:
        E=[(x,y) for x in X for y in L if d[y] and M[x][y]==i]
        U.append({x for x,y in E})
        V.append({y for x,y in E})
    delta=sum(cnt[y]-a*(M[x][y]>=0) for i in L for x in U[i] for y in V[i])
    assert 8*n*delta >= a*sum(d)**2-4*a*a*n*n
    moment=0
    cuts=0
    for sample in combinations(L,r):
        groups={}
        for x in X:
            groups.setdefault(tuple(i for i in sample if x in U[i]),[]).append(x)
        projection=gain=energy=0
        for key,part in groups.items():
            b=len(part)
            for y in L:
                T=sum(y in V[i] for i in key)
                moment+=b*T*T
                z=sum(M[x][y]>=0 for x in part)
                projection+=T*(cnt[y]*b-a*z)
                gain+=b*(F(z,b)-F(cnt[y],a))**2
                energy+=F(z*z,b)-F(b*cnt[y]**2,a*a)
        assert gain==energy
        cuts+=projection
        assert projection==sum(cnt[y]-a*(M[x][y]>=0) for i in sample
                               for x in U[i] for y in V[i])
    assert cuts*n==comb(n,r)*r*delta
    assert moment<=2*a*n*comb(n,r)
    return comb(n,r)

if __name__=="__main__":
    total=cases=0
    negative=0
    for M in small():
        total+=1
        e,D,T,q=spectral(M)
        negative+=T*T>e*D
        for a in range(1,4):
            for X in combinations(range(3),a):
                cases+=group(M,X)
    print("Order 3, up to colour names:", total, "samples:", cases, "strict negative witnesses:", negative)
    M=[[-1]*14 for _ in range(14)]
    for g in range(6):
        for i,j in enumerate(P):
            M[row(i,g)][col(j,g)]=g
    print("Order 14 (edges, D, T, quadratic form):", spectral(M))
    print("Order 14 sample counts:", [group(M,range(k)) for k in (1,2,4,7,14)])
