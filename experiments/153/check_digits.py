"""Finite controls for the path and set circuit obstructions in digitos.md."""
from collections import Counter
from itertools import combinations, count
from random import Random

if not __debug__:
    raise RuntimeError("Assertions required")

rng=Random(15331)

def sidon_inside(A):
    S=set()
    diffs=set()
    for x in rng.sample(sorted(A),len(A)):
        new={abs(y-x) for y in S}
        if len(new)==len(S) and new.isdisjoint(diffs):
            S.add(x)
            diffs.update(new)
    assert len(diffs)==len(S)*(len(S)-1)//2
    return S

def intersections(A,S,T,assigned,m,U):
    C=Counter()
    classes=set()
    for b in S:
        e,p,P,Z=assigned[b]
        assert p in P and len(P)<=U and len(Z)==T
        classes.add(e)
        C.update(b-p+z for z in Z)
    assert len(classes)<=m and set(C)<=A
    ss=sum(r*r for r in C.values())
    assert len(S)**2*T*T <= len(A)*ss
    assert ss<=len(S)*T + m*m*U*U*T*T

def check_rank_bound(S):
    S={s-min(S) for s in S}
    n=len(S)
    for V in (1,2,3,7,11,17):
        U=max(S)//V+1
        rows={}
        for x in S:
            i,j=divmod(x,V)
            rows.setdefault(i,set()).add(j)
        tr2=sum(len(a & b)**2 for a in rows.values() for b in rows.values())
        assert tr2<=n+2*(U+V-2)
        # Rank over two gives a lower bound on real rank.
        pivots={}
        for row in rows.values():
            z=sum(1<<j for j in row)
            while z and z.bit_length() in pivots:
                z^=pivots[z.bit_length()]
            if z:pivots[z.bit_length()]=z
        # The trace argument itself works over the reals, so test it there.
        from fractions import Fraction
        gram=[[Fraction(len(a&b)) for b in rows.values()] for a in rows.values()]
        rank=0
        for i in range(len(rows)):
            k=next((j for j in range(rank,len(rows)) if gram[j][i]),None)
            if k is None:continue
            gram[k],gram[rank]=gram[rank],gram[k]
            for j in range(rank+1,len(rows)):
                if gram[j][i]:
                    factor=gram[j][i]/gram[rank][i]
                    gram[j]=[x-factor*y for x,y in zip(gram[j],gram[rank])]
            rank+=1
        assert len(pivots)<=rank and rank*tr2>=n*n

def paths():
    paths=[{0:[]}]
    X=[{0}]
    edges=[]
    for v in range(1,10):
        paths.append({})
        for _ in range(rng.randint(2,4)):
            u,w=rng.randrange(v),rng.randint(-10,10)
            edge=len(edges)
            edges.append((u,v,w))
            for p,walk in paths[u].items():
                paths[v][p+w]=walk+[(edge,p+w)]
        X.append(set(paths[v]))
    A=X[-1]
    S=sidon_inside(A)
    check_rank_bound(S)
    if S==A and len(A)>=2:assert len(edges)>=len(S)
    for T in range(2,len(A)+1):
        assigned={}
        for b in S:
            for edge,p in paths[-1][b]:
                u,v,w=edges[edge]
                if len(X[v])>=T:
                    assigned[b]=(edge,p,{z+w for z in X[u]},sorted(X[v])[:T])
                    break
        intersections(A,S,T,assigned,len(edges),T)

def circuits():
    X=[{x} for x in (-7,-3,0,5,8)]
    rules=[None]*len(X)
    for _ in range(12):
        i,j=rng.choices(range(len(X)),k=2)
        plus=rng.choice((False,True))
        rules.append((plus,i,j))
        X.append({x+y for x in X[i] for y in X[j]} if plus else X[i]|X[j])
    A=X[-1]
    S=sidon_inside(A)
    for T in range(2,len(A)+1):
        assigned={}
        for b in S:
            v,p=len(X)-1,b
            while True:
                plus,i,j=rules[v]
                if plus:
                    x=next(x for x in X[i] if p-x in X[j])
                    nodes=[(i,x),(j,p-x)]
                else:
                    nodes=[(i,p)] if p in X[i] else [(j,p)]
                w,q=max(nodes,key=lambda a:len(X[a[0]]))
                if len(X[w])<T:
                    assigned[b]=((v,None if plus else w),p,X[v] if plus else X[w],sorted(X[v])[:T])
                    break
                v,p=w,q
        intersections(A,S,T,assigned,24,T*T)

for _ in range(500):
    paths()
    circuits()
print("500 weighted digraphs and digit cuts, 500 binary set circuits, all thresholds.")
