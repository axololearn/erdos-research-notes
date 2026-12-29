"""Fano pattern charges and exact comparisons in the online transversal bound."""
from fractions import Fraction
from itertools import combinations

if not __debug__:
    raise RuntimeError("Enable assertions")

points = set(range(1, 8))
lines = [{j for j in points if (i & j).bit_count() % 2 == 0}
         for i in [1, 2, 4, 7, 3, 5, 6]]
q = Fraction(28, 25)
assert q**4 + 2*q**-3 < 3
assert Fraction(81, 10) < 3*q**9
assert Fraction(7) < 3*q**8
assert all(len(x) == 3 for x in lines)
assert all(len(x & y) == 1 for x, y in combinations(lines, 2))
for j in points:
    assert sum(j in a for a in lines) == 3
    for k in points-{j}:
        assert sum({j,k} <= a for a in lines) == 1
score = [0]*7
for stage, e in enumerate(lines, 1):
    score = [s+(4 if i in e else -3) for i, s in enumerate(score, 1)]
    potential = sum(q**s for s in score)
    assert max(score) <= 8 and potential <= Fraction(81, 10)
    print(stage, sorted(score), potential)
assert score == [0]*7
print("All incidence, cycle and partial-step inequalities hold.")
