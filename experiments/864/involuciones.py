"""Comprobación exacta de la matriz de cada ancla y de las desigualdades.
python3 -B experiments/864/involuciones.py
Se almacenan magnitudes dobles para incluir centros semienteros.
"""
from collections import Counter
from itertools import combinations_with_replacement
from fractions import Fraction


def valid(b):
    s=[i+j for i,j in combinations_with_replacement(b,2)]
    d={i-j for i in b for j in b}
    return len(set(s))==len(s) and d.isdisjoint(s)


def check(b,m):
    k=len(b)
    # r(h) cuenta las diferencias antes de dividir los exponentes dobles.
    r=Counter((i-j)%(2*m) for i in b for j in b if i!=j)
    assert not r[0] and max(r.values(),default=0)<=2
    duplicates=sum(v==2 for v in r.values())
    holes=m-1-len(r)
    assert holes==m-1-k*(k-1)+duplicates
    exc={x for x in b if (-x)%(2*m) in {y%(2*m) for y in b}}
    assert len(exc)<=3
    A=3*m*k-2*sum(max(y,m) for y in b)  # escala 2mk
    assert A<=m*k
    left=Fraction(0)
    for x in b:
        if x in exc:
            continue
        graph=Counter((y,z) for y in b for z in b if (x+y+z)%(2*m) in {c%(2*m) for c in b})
        assert graph==Counter((z,y) for y,z in graph)
        deg=Counter(y for y,z in graph)
        assert all(deg[y]==r[(x+y)%(2*m)] for y in b)
        lhs=A-x*k
        rhs=sum((1-deg[y])*(3*m-x-2*y) for y in b)
        assert lhs<=rhs
        if lhs>0:
            left+=Fraction(lhs,3*m-x)
    if A>0:
        assert left<=2*holes+Fraction(m*k+A,3*m*k-A)*duplicates
    return len(b)-len(exc), int(left>0)


def systems(m,parity):
    pool=range(2-parity,2*m+1,2)
    def visit(start,b):
        if b: yield b
        for x in pool[start:]:
            if valid(b+(x,)):
                yield from visit(pool.index(x)+1,b+(x,))
    yield from visit(0,())


if __name__=='__main__':
    for m in (6,10,14,18,22,26):
        count=rows=active=0
        for parity in range(2):
            for b in systems(m,parity):
                h,a=check(b,m)
                count+=1
                rows+=h
                active+=a
        print(m,count,rows,active)
