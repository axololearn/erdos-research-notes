"""Exact checks of the permutation lift in all six orders of the three classes."""
from collections import Counter
from itertools import permutations, product
from functools import lru_cache
from energy import small
from order14 import P, row, col

if not __debug__:
    raise SystemExit("Use Python without -O")


@lru_cache(None)
def mul(p,q):
    return tuple(p[j] for j in q)


@lru_cache(None)
def inv(p):
    return tuple(p.index(j) for j in range(len(p)))


def audit(m,all_extensions):
    n=len(m)
    pts=tuple(range(n))
    listed=[(x,y,m[x][y]) for x,y in product(pts,repeat=2) if m[x][y]>=0]
    count=paths=energy=0
    for a,b,c in permutations(range(3)):
        E=[(e[a],e[b],e[c]) for e in listed]
        D=sorted({i for i,_,_ in E})
        choices=[]
        for i in D:
            fixed={u:v for j,u,v in E if j==i}
            free=sorted(set(pts)-fixed.keys())
            out=sorted(set(pts)-set(fixed.values()))
            L=[]
            for image in permutations(out):
                f={**fixed,**dict(zip(free,image))}
                L.append(tuple(f[u] for u in pts))
                if not all_extensions:
                    break
            choices.append(L)
        for values in product(*choices):
            maps=dict(zip(D,values))
            count+=1
            quot=Counter(mul(inv(p),q) for p,q in product(values,repeat=2))
            energy+=sum(t*t for t in quot.values())
            degree=Counter(u for _,u,_ in E)
            lifted=0
            for o in pts:
                inputs={}
                for j,u,v in E:
                    if v==o:
                        s=inv(maps[j])
                        assert s[o]==u and u not in inputs
                        inputs[u]=s
                for i,u,v in E:
                    if u not in inputs:
                        continue
                    s=inputs[u]
                    p=maps[i]
                    t=mul(p,s)
                    assert t[o]==v
                    lifted+=1
                    for r in values:
                        if r[o]==v:
                            h=mul(inv(r),t)
                            assert h[o]==o
                            assert mul(mul(p,mul(s,inv(h))),inv(r))==pts
            assert lifted==sum(t*t for t in degree.values())
            paths+=lifted
    return count,paths,energy


if __name__=="__main__":
    out=[audit(M,True) for M in small()]
    print(len(out),[sum(x) for x in zip(*out)])
    M=[[-1]*14 for _ in range(14)]
    for g in range(6):
        for i,j in enumerate(P):
            M[row(i,g)][col(j,g)]=g
    print(audit(M,False))
