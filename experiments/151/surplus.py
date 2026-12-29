"""Local incoming and outgoing star weights for a proposed obstruction of order 53."""
from links import *


def incoming(a,base=None):
    n=len(a)
    if base is None:
        base=[w(b.bit_count()) for b in a]
    masks={}
    for I in indep(a):
        for T in combinations(I,3):
            masks[T]=min(masks.get(T,4), 7-len(I)-sum(base[i] for i in T))
    if min(masks.values())<0:
        return -1
    # A corner may be in no independent triple. Weight is at most 6
    by=[[] for i in range(n)]
    for t in masks:
        for i in t:
            by[i].append(t)
    z=[0]*n
    def go(i):
        if i==n:
            return sum(z)
        lim=min(6-base[i],min((masks[t]-sum(z[j] for j in t if j<i) for t in by[i]),default=6))
        m=-1
        for j in range(lim+1):
            z[i]=j
            m=max(m,go(i+1))
        return m
    return sum(base)+go(0)


def out(a):
    n=len(a)
    return [b.bit_count()-4+max(map(len,indep(a,((1<<n)-1)^b^(1<<i)))) for i,b in enumerate(a)]


if __name__=='__main__':
    for n in range(8,12):
        B=defaultdict(list)
        for line,a in graphs(n):
            if star(a)>7:
                continue
            d=[b.bit_count() for b in a]
            e=sum(d)-3*n
            given=out(a)
            cap=incoming(a)
            B[e].append((cap-sum(given),line,''.join(map(str,sorted(d))), ''.join(map(str,sorted(given))),cap))
        for e,t in sorted(B.items()):
            print(n,e,sorted(t,reverse=True)[:3])
