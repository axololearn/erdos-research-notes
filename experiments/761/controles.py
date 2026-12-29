"""Prueba finita del código superior de controles de XG.

Se relajan las condiciones de alternancia. Se comprueban todas las
ausencias y controles con el recuento de símbolos activos prescrito.
"""
from itertools import combinations
from math import comb
from fractions import Fraction


def test(k, t):
    u = 2*k + t
    codes = {}
    under = comb(u, t)
    bound = 0
    for m in range(t//2 + 1):
        term = comb(k-1, m)*comb(u-m, t-2*m)
        bound += term
        assert Fraction(term, under) <= comb(k-1, m)*Fraction(t, 2*k)**(2*m)
        for C in combinations(range(1, k), m):
            for dr in combinations(range(k+1, u+1), m):
                D = dr[::-1]
                free = set(range(1, u+1)).difference(C, D)
                for F in combinations(sorted(free), t-2*m):
                    active = free.difference(F)
                    if any(sum(x <= c or x >= d for x in active) != 2*c
                           for c,d in zip(C,D)):
                        continue
                    assert codes.setdefault((C, F), D) == D
                    ranked = [x for x in range(u,0,-1) if x not in F]
                    for i,(c,d) in enumerate(zip(C,D),1):
                        assert ranked[c + 2*i + sum(x <= c for x in F) - 1] == d
    assert under <= len(codes) <= bound
    print(k,t,under,len(codes),bound)


for k in range(1,7):
    for t in range(7):
        test(k,t)
