"""Possible internal support graphs at a marked four-clique of order 53."""
from links import *
from itertools import permutations

def subs(s):
    t=s
    while True:
        yield t
        if not t:break
        t=(t-1)&s

def bits(m):
    while m:
        t=m&-m
        m^=t
        yield t.bit_length()-1

def adj(a,m):
    n=0
    for i in bits(m): n|=a[i]
    return n

def overlap(a):
    n=len(a)
    tris=[]
    used=0
    for i in range(n):
        for j in bits(a[i]&((1<<i)-1)):
            for k in bits(a[i]&a[j]&((1<<j)-1)):
                t=(1<<i)|(1<<j)|(1<<k)
                if used&t: return None
                used|=t
                tris.append(t)
    return tris

def configurations(a,tris,typ,s):
    n=len(a)
    allv=(1<<n)-1
    d=[m.bit_count() for m in a]
    must=tris[:]
    for i in range(n):
        for j in bits(a[i]&((1<<i)-1)):
            if not (a[i]&a[j]):
                must.append((1<<i)|(1<<j))
    good=[m for m in subs(allv) if not (adj(a,m)&m)]
    hitting=[m for m in good if all(m&t for t in must)]
    for P in combinations(range(n),3):
        p=sum(1<<i for i in P)
        for ex in ([-1]+list(bits(allv^p)) if typ==4 else [-1]):
            f=p|(1<<ex if ex>=0 else 0)
            A=n-f.bit_count()
            if n+(typ-f.bit_count())>s:continue
            if any(not all((3<=d[i]+int(f>>i&1)<=4) for i in bits(t)) or
                   sum(d[i]+int(f>>i&1) for i in bits(t))>10 for t in tris):continue
            if any(1==d[i]==d[j] and not any(f>>k&1 for k in (i,j)) for i in range(n) for j in bits(a[i])):continue
            HS=sum(d[i] for i in P)
            base=2*HS-6+A+(d[ex] if ex>=0 else 0)
            for g in (P if typ==4 else [None]):
                if ex>=0 and a[g]>>ex&1: continue
                groups=[(1<<i) | (1<<ex if g==i and ex>=0 else 0) for i in P]
                if any(m&f in (f, f^groups[0],f^groups[1],f^groups[2]) for m in hitting):
                    continue
                Y=allv^f
                add=tuple(max(m.bit_count() for m in good if not (m & (f|adj(a,k)))) for k in groups)
                yield (A,base,add,len(tris)),(P,g)
