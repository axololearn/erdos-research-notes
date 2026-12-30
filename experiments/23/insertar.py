"""Comprueba los dos ensayos de variación en la circulante de orden 13."""
from itertools import combinations

n = 13
V = set(range(n))
N = [{(i + h) % n for h in (-5, -1, 1, 5)} for i in range(n)]
assert all(j not in N[i] if i == j else (j in N[i]) == (i in N[j])
           for i in V for j in V)
assert all(bool(N[i] & N[j]) == (j not in N[i]) for i, j in combinations(V, 2))

def row(A):
    return [len(N[i] & (A if i in A else V - A)) for i in range(n)]

def subsets(U, r):
    return map(set, combinations(sorted(U), r))

cuts = [A for r in range(n) for A in subsets(V - {0}, r)]
cost = min(sum(row(A)) for A in cuts)
good = [A for A in cuts if sum(row(A)) == cost]
assert (cost, len(good)) == (12, 26)
assert [sum(col) for col in zip(*map(row, good))] == [24] * n
# Independientes de cuatro puntos distintos de las vecindades.
I = [S for S in subsets(V, 4) if S not in N and all(not (S & N[i]) for i in S)]
assert len(I) == 26
def load(A, S):
    return min(len(A & S), len(S - A))

assert all(sum(load(A, S) for S in I) == 28 for A in good)
# En cada corte inactivo el coste de las nuevas aristas es no negativo.
# Masa adicional conjunta 1/2 en las unidades de la plantilla.
from fractions import Fraction as F
def total(A):
    return F(sum(row(A)), 2) + F(sum(load(A, S) for S in I), 52)
new = min(map(total, cuts)) / F(27, 2)**2
assert new == F(340, 9477) and new > F(6, 169)
print(cost // 2, len(good), len(I), new)
