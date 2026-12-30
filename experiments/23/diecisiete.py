"""Independientes maximales de cuatro clases con índices distintos en Clebsch."""
from itertools import combinations

V = range(16)

def edge(i, j):
    dif = (i - j) % 8
    if i < 8 and j < 8:
        return dif in (1,4,7)
    if i >= 8 and j >= 8:
        return dif in (3,4,5)
    return dif in (1,7)

def rep(I):
    return min(tuple(sorted(8*(i//8)+(u*i+r)%8 for i in I))
               for u in (-1,1) for r in range(8))

cases = [I for I in combinations(V,4)
         if len({i%8 for i in I}) == 4 and
         not any(edge(i,j) for i,j in combinations(I,2)) and
         all(j in I or any(edge(i,j) for i in I) for j in V)]
print(len(cases))
witness = {(0,3,13,14):(13,6,8), (0,11,12,13):(12,3,5)}
assert {rep(I) for I in cases} == set(witness)
for I, (k,u,v) in witness.items():
    for j in (u,v):
        assert [i for i in I if edge(i,j)] == [k]
    disjoint = [J for J in cases if not set(I) & set(J)]
    assert all(u not in J or v not in J for J in disjoint)
    print(I, disjoint)
