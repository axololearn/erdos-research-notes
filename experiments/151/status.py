"""Projection of labelled local states onto possible triangles. See notes/151."""
from color import *
from functools import lru_cache

def values(a):
    return [i for i in range(a.bit_length()) if (a>>i)&1]

def subgraphs(a,edges=None,k=0):
    if edges is None:
        edges=[(i,j) for i,b in enumerate(a) for j in values(b) if i<j]
    yield a
    for t in range(k,len(edges)):
        i,j=edges[t]
        if min(a[i].bit_count(),a[j].bit_count())<=2:
            continue
        b=a.copy()
        b[i]^=1<<j
        b[j]^=1<<i
        if not bip(b) and pot(b):
            yield from subgraphs(b,edges,t+1)

def upper(a,b):
    m=[6]*len(a)
    for I in indep(a):
        if len(I)<3:
            continue
        for i in I:
            m[i]=min(m[i],7-len(I)-sum(sorted((b[j] for j in I if i!=j),reverse=True)[:2]))
    return m

def states():
    for n in range(8,12):
        for line,a in graphs(n):
            if star(a)>7 or not pot(a):
                continue
            for f in subgraphs(a):
                yield State(line,a,f)

class State:
    def __init__(self,line,a,f):
        self.line=line
        self.a=a
        self.f=f
        self.n=len(a)
        self.X=[v.bit_count() for v in a]
        self.C=[v.bit_count() for v in f]
        self.delta=sum(self.C)-3*self.n
        self.leave=out(a)
        self.lo=[w(x) for x in self.X]
        self.hi=upper(a,self.lo)
    def labels(self):
        return [(self.C[i],self.X[i],self.leave[i],self.lo[i],self.hi[i],self.n) for i in range(self.n)]

def match(a,b):
    c,x,y,l,h,n=a
    d,u,v,p,q,m=b
    # a at v, b at u.
    return c==d and y+max(0,u-x)<=q and v+max(0,x-u)<=h

def incoming_min(a,b):
    return b[2]+max(0,a[1]-b[1])

def stats(V):
    print(len(V),sorted(Counter(v.delta for v in V).items()))
    print('nonnegative',[(v.line,v.delta) for v in V if v.delta>=0])

if __name__=='__main__':
    V=list(states())
    stats(V)
    for t in range(10):
        D=set(a for v in V for a in v.labels())
        K=defaultdict(list)
        for a in D:
            K[a]=[b for b in D if match(a,b)]
        print('labels',len(D))
        T=[]
        for v in V:
            L=v.labels()
            if any(not K[z] for z in L):continue
            lo=[max(z[3],min(incoming_min(z,b) for b in K[z])) for z in L]
            if star(v.a,weights=lo)>7:continue
            v.lo=lo
            v.hi=upper(v.a,lo)
            T.append(v)
        V=T
        stats(V)
