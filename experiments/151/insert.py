"""Test extension of a partial red graph across a vertex of a K4-free link.

Read graph6 via stdin. The vertices of a connected link have degree >= 2.
An extension selects red edges from the new vertex into a red-independent
set S intersecting every maximal link clique having no red edge yet.
"""
from links import parse6
from itertools import combinations
from collections import Counter
import sys

def extend(a):
    n=len(a)
    edges=[(i,j) for j in range(n) for i in range(j) if a[i]>>j&1]
    m=len(edges)
    def mask(vs):
        return sum(1<<i for i in vs)
    def span(s):
        return sum(1<<j for j,(x,y) in enumerate(edges) if (s>>x)&(s>>y)&1)
    triangles=[mask(x) for x in combinations(range(n),3) if span(mask(x)).bit_count()==3]
    ts=[span(t) for t in triangles]
    pairs=[mask(e) for i,e in enumerate(edges) if not any(t>>i&1 for t in ts)]
    req=sorted([(t,span(t)) for t in pairs+triangles])
    sols=[]
    for S in range(1<<n):
        needs=tuple(t for c,t in req if not c&S)
        sols.append((span(S),needs))
    sols.sort(key=lambda row:(len(row[1]),row[0].bit_count()))
    def fail(red,free):
        for t in ts:
            left=t&~red
            if not left: return None
            if not (left&(left-1)):free&=~left
        opt=None
        for m,need in sols:
            if red&m or not all(red&t for t in need):continue
            choices=m&free
            if not choices:return None
            if opt is None or choices.bit_count()<opt.bit_count(): opt=choices
        if opt is None:return red
        while opt:
            x=opt&-opt
            opt^=x
            free^=x
            ans=fail(red|x,free)
            if ans is not None:return ans
        return None
    return fail(0,(1<<m)-1),len(triangles),len(edges)

if __name__=='__main__':
    counts=Counter()
    examples={}
    for row in sys.stdin:
        s=row.strip()
        a=parse6(s)
        fail,t,e=extend(a)
        counts[len(a),bool(t),fail is not None]+=1
        if fail is not None:examples.setdefault((len(a),t,e),(s,fail))
    print(sorted(counts.items()))
    print(sorted(examples.items())[:25])
