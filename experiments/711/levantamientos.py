"""Verificaciones enteras de notes/711/levantamientos.md."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import prod

if not __debug__:
    raise RuntimeError("Se necesitan las aserciones")


def powers(values):
    return prod(x**x for x in Counter(values).values())


@lru_cache(None)
def choices(idx,T):
    """Cuenta directamente los vectores enteros de la definición de N."""
    return sum(all(abs(a[0]*idx[0]-b*j)<=2*T for b,j in zip(a,idx))
               for a in product(range(-T,T+1),repeat=len(idx)))


@lru_cache(None)
def total(K,T,r):
    assert K>=8*T
    result=sum(choices(idx,T) for idx in product(range(K,2*K),repeat=r))
    assert result<=K**r+2*K*T*(51*T)**(r-1)
    return result


def check(n,steps,b,R,K,r):
    M=len(steps)
    assert all(n//2<q<=n and 0<=b[q]<q for q in steps)
    T=(n+R-1)//R
    bound=total(K,T,r)
    A=[(q%R,b[q]%R) for q in steps]
    hits=defaultdict(list)
    inc=[]
    for q,i in product(steps,range(K,2*K)):
        x=b[q]+i*q
        inc.append((x,i))
        hits[x].append((q,i))
    # Cada clave indica índices y residuos fijados, sin fijar el valor x.
    fixed=Counter()
    for points in hits.values():
        for row in product(points,repeat=r):
            idx=tuple(i for q,i in row)
            residues=tuple(q%R for q,i in row)
            fixed[idx,residues]+=1
    assert all(count<=choices(idx,T) for (idx,rs),count in fixed.items())
    pa=powers(A)
    px=powers(x for x,i in inc)
    pzi=powers((x%R,i) for x,i in inc)
    # exp(MK veces la desigualdad (1)), usando la suma exacta en (2).
    assert pa**(r*K)*px**(r-1)*K**(M*K)<=pzi**(r-1)*bound**(M*K)
    return len(hits),max(fixed.values())


if __name__=='__main__':
    n=12
    steps=range(7,13)
    for r in (2,3):
        print("K,T,r,suma N",16,2,r,total(16,2,r))
        print("K,T,r,suma N",24,3,r,total(24,3,r))
        examples=[]
        for bits in product(range(2),repeat=len(steps)):
            for R,K in ((6,16),(4,24)):
                examples.append(check(n,steps,dict(zip(steps,bits)),R,K,r))
        print("pruebas, máximo de listas",len(examples),max(m for s,m in examples))
        steps2=range(61,121)
        b={q:q*q%60 for q in steps2}
        print("cuadrático, unión, máximo de listas",check(120,steps2,b,60,16,r))
