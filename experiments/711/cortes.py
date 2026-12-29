"""Controles exactos del argumento de entropía en notes/711/cortes.md.

Se comparan exponenciales de entropías multiplicadas por el tamaño de la
muestra. Todos los productos y cocientes usan enteros o fracciones.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import prod

if not __debug__:
    raise RuntimeError("Se necesitan las aserciones")


def multiplicity_power(xs):
    return prod(k**k for k in Counter(xs).values())


def conditional(values, given):
    """Devuelve exp(N H(values | given)), con N observaciones equiprobables."""
    return Fraction(multiplicity_power(given),
                    multiplicity_power(zip(values, given)))


def loss(D, starts, cut, bases):
    rs=[(a-cut)%q for q,a in zip(D,starts)]
    total=Fraction(1)
    Q=1
    for m in bases:
        total*=conditional([a%(Q*m) for a in rs],
                          [(q%(Q*m),a%Q) for q,a in zip(D,rs)])
        Q*=m
    assert Q>=max(D)
    return total


def check(D, starts, cut, bases, B, first):
    M=len(D)
    e=loss(D, starts, cut, bases)
    factor=prod(1+Fraction(m*((B+m-1)//m),B) for m in bases)
    rows=[]
    largest=0
    for i in range(first,first+B):
        out=[cut+(a-cut)%q+i*q for q,a in zip(D,starts)]
        largest=max(largest,len(set(out)))
        rows.extend((q,(i,x)) for q,x in zip(D,out))
    left=conditional([q for q,key in rows],[key for q,key in rows])
    right=e**B*factor**(B*M)
    assert left<=right
    assert largest**M*factor**M*e>=M**M
    return e==1


def geometric(D, starts, L, m):
    n=max(D)
    M=len(D)
    U={x for q,a in zip(D,starts) for x in range(a%q,n*L,q)}
    depth=0
    while m**depth<n:
        depth+=1
    e=loss(D,starts,0,[m]*depth)
    J=0
    pieces=set()
    while (4**J+1)*m<=L:
        block={a%q+i*q for q,a in zip(D,starts)
               for i in range(4**J*m,(4**J+1)*m)}
        assert block<=U and not pieces&block
        assert len(block)**M*e*2**(depth*M)>=M**M
        pieces.update(block)
        J+=1
    assert len(U)**M*e*2**(depth*M)>=(M*J)**M
    return J,len(U),e==1


if __name__=='__main__':
    D=tuple(range(9,17))
    count=zero=0
    for A in product(range(2),repeat=len(D)):
        for bases in ((2,2,2,2),(3,2,3),(5,5)):
            for B in (2,5,7):
                for c in (0,13,37):
                    zero+=check(D,A,c,bases,B,c%3)
                    count+=1
    print("ensayos, incertidumbre cero",count,zero)
    D=tuple(range(63,126))
    for A in (tuple(2*q+3 for q in D),tuple(q*q%29 for q in D)):
        check(D,A,0,(5,5,5),5,20)
        print("bloques, unión, incertidumbre cero",geometric(D,A,1300,5))
