"""Strong cliques in chain graphs, split graphs with leaves, and expansions of C5."""
from itertools import product, combinations
from fractions import Fraction
from collections import Counter

def loss(G,d,e):
    x,y=e
    S=(G[x]|G[y])-{x,y}
    return d*len(G[x]&G[y])+sum(len(G[z]&S) for z in S)//2

def weight(edges,d):
    G=[set() for _ in range(2*d+2*len(edges))]
    for x,y in edges:
        G[x].add(y)
        G[y].add(x)
    assert max(map(len,G))<=d
    assert all((G[x]|G[y])&{u,v} for (x,y),(u,v) in combinations(edges,2))
    L=Counter(loss(G,d,e) for e in edges)
    k=5*d*d//4
    delta=2*d*(d-1)
    w=sum(Fraction(m*3,9*(k//2)+3*(k%2)-3*(delta-l)-1)
          for l,m in L.items() if delta-l>=k)
    return w,L

def cases(d):
    def t(parts):
        yield parts
        if len(parts)<d:
            for j in range(1,(parts[-1] if parts else d)+1):
                yield from t(parts+(j,))
    for p in t(()):
        if p:yield p,[(i,d+j) for i,num in enumerate(p) for j in range(num)]
def pentagons(d):
    for p in product(range(1,d),repeat=5):
        if not all(p[i]+p[i-2]<=d for i in range(5)):continue
        if any(p>q[i:]+q[:i] for i in range(5) for q in (p,p[::-1])):continue
        V=[range(sum(p[:i]),sum(p[:i+1])) for i in range(5)]
        yield p,[(x,y) for i in range(5) for x in V[i] for y in V[i-1]]
def star(d):
    for s in range(1,d+2):
        yield s,list(combinations(range(s),2))+[(i,s+i*d+j) for i in range(s) for j in range(d+1-s)]
if __name__=="__main__":
    for d in [5,6,7]:
        for f in [cases,pentagons,star]:
            a=[(weight(e,d),p) for p,e in f(d)]
            (w,L),p=max(a,key=lambda t:t[0][0])
            print(d,f.__name__,len(a),len([t for t in a if t[0][0]>2]),float(w),p,dict(sorted(L.items())))
