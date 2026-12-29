"""Prueba finita del recuento de caminos de saltos primos en una diferencia fija."""
from collections import Counter, defaultdict
from itertools import combinations
from math import factorial, gcd, isqrt

if not __debug__:
    raise RuntimeError("La comprobación necesita las aserciones de Python")


def prime(a):
    return a > 1 and all(a%d for d in range(2,isqrt(a)+1))


def cases(n,k):
    assert 2*k<n//2
    p=[v for v in range(n//2+1,n+1) if prime(v)]
    t=[v for v in range(k,2*k) if prime(v)]
    products=sorted((u*q,u,q) for u in t for q in p)
    hist=Counter(a-b for (a,u,q),(b,v,r) in combinations(products,2) if u!=v and q!=r)
    for dif,_ in hist.most_common(15):
        graph=defaultdict(list)
        value={a:(u,q) for a,u,q in products}
        for a,u,q in products:
            if a+dif not in value:
                continue
            v,r=value[a+dif]
            if r==q or u==v:
                continue
            graph[(1,q)].append((u,v,(-1,r)))
            graph[(-1,r)].append((v,u,(1,q)))
        for edges in graph.values():
            for j in (0,1,2):
                assert len(edges)==len({e[j] for e in edges})
        yield -dif,graph


def paths(z,graph,n,k,d):
    W=(2*k)**d
    V=d*(2*k)**(d-1)
    total=largest=mult=0
    for start in graph:
        end=defaultdict(Counter)
        def visit(v,steps,A,B,C,labels):
            assert start[1]*A-v[1]*B==z*C and gcd(A,B)==1
            if not steps:
                assert max(A,B)<=W and abs(C)<=V
                end[v][(B,C)]+=1
                return
            for t,u,w in graph[v]:
                if t in labels or u in labels:
                    continue
                visit(w,steps-1,A*t,B*u,C*t+B*v[0],labels|{t,u})
        visit(start,d,1,1,0,set())
        for v,counts in end.items():
            total+=sum(counts.values())
            largest=max(largest,len(counts))
            mult=max(mult,max(counts.values()))
            assert max(counts.values())<=factorial(d)**2
            assert (len(counts)-1)*start[1]<=4*W*V
            for (B1,C1),(B2,C2) in combinations(counts,2):
                det=B1*C2-B2*C1
                assert det!=0 and det%start[1]==0
    return total,largest,mult


def check(n,k):
    data=list(cases(n,k))
    for d in (2,3,4):
        t,a,b=zip(*(paths(z,g,n,k,d) for z,g in data))
        print(f"n={n} K={k} d={d} diferencias={len(data)} caminos={sum(t)}"
              f" productos={max(a)} órdenes={max(b)}")


if __name__=="__main__":
    for n,k in ((503,16),(1009,42),(2003,90)):
        check(n,k)
