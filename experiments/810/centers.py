"""Exact local checks for paletas, centros and colisiones, using energy.py's arrays."""
from fractions import Fraction
from itertools import combinations, permutations, product
from energy import small
from order14 import P, row, col

if not __debug__:
    raise SystemExit("Use Python without -O")


def audit(m, exhaustive):
    n = len(m)
    V = range(n)
    A = {(i,j) for i,j in product(V, repeat=2) if m[i][j]>=0}
    out = [set(m[i])-{-1} for i in V]
    inc = [{m[j][i] for j in V}-{-1} for i in V]
    L = sum(len(out[i]-out[j])+len(inc[j]-inc[i]) for i,j in A)
    assert 2*L == (sum(len(out[i]^out[j])+len(inc[i]^inc[j]) for i,j in A)
                   + sum((len(out[i])-len(inc[i]))**2 for i in V))
    bad = set()
    for i,j,c in product(V, repeat=3):
        first = any(m[i][k]==c and (j,k) in A for k in V)
        second = any(m[k][j]==c and (k,i) in A for k in V)
        if first!=second:
            bad.add((i,j,c,first))
    assert len(bad)>=L
    E = [{(x,z) for x,z in product(V,repeat=2) if m[x][y]==m[y][z]>=0} for y in V]
    assert all(len(E[y])==len(out[y]&inc[y]) for y in V)
    conflicts = set()
    for y in V:
        for x,z in E[y]:
            for w in V:
                if y!=w and (x,w) in A and (w,z) in A:
                    witness=(y,w,m[x][y],True)
                    assert witness in bad and witness not in conflicts
                    conflicts.add(witness)
    for t in (range(1,n+1) if exhaustive else [n]):
        for T in combinations(V,t):
            left=[{y for y in T if any(i==x for i,_ in E[y])} for x in V]
            right=[{y for y in T if any(j==z for _,j in E[y])} for z in V]
            score = Fraction()
            for y in T:
                for x,z in E[y]:
                    X,Y=left[x],right[z]
                    h=len(set(T)-(X^Y))
                    assert h==2+t-len(X)-len(Y)+2*(len(X&Y)-1)
                    score+=Fraction(1,h)
            if exhaustive:
                # First difference, independent of formula for h.
                actual=[sum(all(((w in left[x])!=(w in right[z]))
                                for w in order[:i])
                            for i,y in enumerate(order) for x,z in E[y])
                        for order in permutations(T)]
                assert score*len(actual)==sum(actual)
    return len(A),len(bad),L,len(conflicts)


if __name__=="__main__":
    results=[audit(M,True) for M in small()]
    print(len(results),[sum(v) for v in zip(*results)])
    M=[[-1]*14 for _ in range(14)]
    for g in range(6):
        for i,j in enumerate(P):
            M[row(i,g)][col(j,g)]=g
    print(audit(M,False))
