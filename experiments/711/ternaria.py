"""Búsqueda de obstrucciones de Hall con tres términos y cifras ternarias."""
from itertools import product
from math import isqrt

if not __debug__:
    raise RuntimeError("Se necesitan las aserciones")


def primes(N):
    tab=bytearray([1])*(N+1)
    tab[0]=tab[1]=0
    for a in range(2,isqrt(N)+1):
        if tab[a]:
            tab[a*a::a]=bytes(1+(N-a*a)//a)
    return tab


def motif(weights):
    rows=[]
    for t in product((-1,0,1),repeat=len(weights)):
        neg=sum(w for i,w in zip(t,weights) if i<0)
        pos=sum(w for i,w in zip(t,weights) if i>0)
        rows.append((pos-neg,2*neg))
    return sorted(rows)


def witness(edges):
    """Busca por caminos de aumento hasta obtener una obstrucción o emparejar todos los pasos."""
    matching={}
    seen=set()
    def dfs(v):
        if v in seen:
            return False
        seen.add(v)
        for x in edges[v]:
            if x not in matching or dfs(matching[x]):
                matching[x]=v
                return True
        return False
    for p in edges:
        seen.clear()
        if not dfs(p):
            rows={v:edges[v] for v in seen}
            assert len(set().union(*rows.values()))==len(rows)-1
            return rows
    return {}


def generate(base,rows,pmax,tab,target):
    edges={}
    for t,b in rows:
        p=base+t
        if p>pmax:
            break
        if p<=max(1,b) or not tab[p] or b+3*p<target:
            continue
        edges[p]=(b,b+p,b+2*p)
    return edges


def certify(rows):
    prev=max(b[0]-p for p,b in rows.items())
    after=min(b[0]+3*p for p,b in rows.items())
    n=max(rows)
    H=after-prev-1
    assert H>=2*n
    tab=primes(n)
    first={p:b[0]-prev-1 for p,b in rows.items()}
    assert all(tab[p] and p>n//2 and 0<=b<p and b+2*p<H<=b+3*p for p,b in first.items())
    U={x for p,b in first.items() for x in range(b,H,p)}
    assert len(U)<len(rows)
    return n,H,len(rows),len(U)


def search(max_n):
    tab=primes(max_n)
    best=(max_n,0,0,0)
    for d in range(3,7):
        unit=motif([3**j for j in range(d)])
        for scale in (2,6,10,30):
            span=scale*(3**d-1)//2
            rows=[(scale*t,scale*b) for t,b in unit]
            for base in range(3*span+1,best[0]+span,2):
                if base+span>2*best[0] or base-span>=best[0]:
                    break
                edges=generate(base,rows,best[0]-1,tab,0)
                group=witness(edges)
                if not group:
                    continue
                assert len(group)>0
                new=certify(group)
                print(d,scale,base,new,flush=True)
                best=new
    return best


if __name__=='__main__':
    print("mejor tamaño",search(50000))
