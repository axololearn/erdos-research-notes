"""Identidades de las notas de extremos y distribución.

No se usan hipótesis asintóticas sobre la longitud ni el tamaño de la unión.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations

if not __debug__:
    raise RuntimeError("Se necesitan aserciones")


def test(starts,L):
    lines={p:[a+i*p for i in range(L)] for p,a in starts.items()}
    near=defaultdict(list)
    for q,S in lines.items():
        for u in S:
            near[u].append(q)
    anchor={u for u in near if len(near[u])>=2}
    I=sum(len(near[u]) for u in anchor)
    weights=Counter()
    first=Counter()
    last=Counter()
    records=set()
    counts=Counter()
    pairs=0
    for q,S in lines.items():
        for i,u in enumerate(S):
            if u not in anchor:
                continue
            first[q,u]+=Fraction(1,I)
            for p in near[u]:
                if p==q:
                    continue
                weight=Fraction(1,I*(len(near[u])-1))
                last[p,u]+=weight
                groups=defaultdict(list)
                for a,w in enumerate(S):
                    if a==i:
                        continue
                    weights[p,w]+=weight/(L-1)
                    k=a-i
                    d=next((d for d in range(6,1,-1) if k%d==0),None)
                    if d is None:
                        continue
                    t=abs(k)//d
                    T=1<<(d-1).bit_length()
                    sign=1 if k>0 else -1
                    groups[t,T,sign].append((sign*d,w))
                for (t,T,sign),entries in groups.items():
                    for (j,y),(l,w) in combinations(entries,2):
                        h=l-j
                        assert 0<h<=T and w-y==t*q*h
                        assert (j*(w-starts[p])-l*(y-starts[p]))%p==0
                        assert (w-starts[p])%p and (y-starts[p])%p
                        key=p,h,l,y,w
                        assert key not in records
                        records.add(key)
                        pairs+=1
                        counts[sign]+=1
    assert first==last and sum(weights.values())==1
    for cutoff in range(1,5):
        chosen={k for k in weights if weights[k]*len(weights)>=cutoff}
        lhs=diag=off=0
        for p in lines:
            xs=[w for r,w in chosen if r==p and (w-starts[p])%p]
            for h in range(1,9):
                cnt=Counter((w%p,w%h) for w in xs)
                lhs+=sum(m*m for m in cnt.values())
            diag+=8*len(xs)
            for x,y in combinations(xs,2):
                if (y-x)%p==0:
                    off+=2*sum((y-x)%h==0 for h in range(1,9))
        assert diag+off==lhs
    return I,len(weights),pairs,dict(counts)


if __name__=='__main__':
    D=(53,59,61,67,71,73,79,83,89,97)
    for starts in ({p:-10*p for p in D},{p:p*p%41-10*p for p in D}):
        print(test(starts,21))
