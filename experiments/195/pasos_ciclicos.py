"""Try changing the modulus when adding a prescribed first residue."""
import sys
from itertools import combinations
from ciclos import Residues
from functools import lru_cache
@lru_cache(maxsize=10)
def residues(m):return Residues(m)

def eligible(g,P,x,timeout=.4):
    choices=g.cyclic+list(g.triples(P))+list(g.demands(P))+g.first(x%g.N)
    return g.solve(choices,timeout=timeout)

def scan(P,x,mods):
    for m in mods:
        if max((*P,x))-min((*P,x))>=m:continue
        r=eligible(residues(m),P,x)
        if type(r)==list:
            assert r[0]==x%m
            assert feasible(residues(m),P+(x,),r)
            return m,r

def feasible(g,P,order):
    t={a:i for i,a in enumerate(order)}
    if not(len(t)==g.N and set(t)==set(range(g.N))):return False
    m=g.N
    aP=set(a%m for a in P)
    for a in range(m):
        for q in range(1,m):
            i,j,k,l=[t[(a+n*q)%m] for n in range(4)]
            if (a in aP or i<j) and j<k<l:return False
    p={a:i for i,a in enumerate(P)}
    for a,b in combinations(P,2):
        c,d=2*b-a,3*b-2*a
        if c in p:
            if p[c]>p[b] and p.get(d,len(p))>p[c]:return False
        elif d not in p and t[d%m]>=t[c%m]:return False
    return True
if __name__=='__main__':
    P=(0,)
    mods=list(map(int,sys.argv[1:]))
    for i in range(32):
        for x in sorted(range(-32,33),key=lambda x:(abs(x),-x)):
            if x in P:continue
            hit=scan(P,x,mods)
            if hit:
                P=P+(x,)
                print(len(P),P,hit[0],flush=True)
                break
        else:break
