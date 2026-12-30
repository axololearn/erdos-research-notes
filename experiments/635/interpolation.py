"""Exact checks for the parity calculation in notes/635/extremos.md."""
from fractions import Fraction
from itertools import combinations
from math import prod

def check(nodes):
    xs = [1 << (nodes[-1] - n) for n in nodes]
    weights = [prod(Fraction(y, y - x) for y in xs if y != x) for x in xs]
    assert all(w.denominator % 2 == 1 for w in weights)
    assert [w.numerator % 2 for w in weights] == [1] + [0] * (len(xs) - 1)
    D = prod(x - y for x, y in combinations(xs, 2))
    assert sum(weights) == 1
    for j in range(1, len(xs)):
        assert sum(w * x**j for x, w in zip(xs, weights)) == 0
    for w in weights:
        assert (D*w).denominator == 1
        assert abs(D*w) <= xs[0] ** (len(xs)*(len(xs)-1)//2)

if __name__ == '__main__':
    for m in range(1, 8):
        count = 0
        for rest in combinations(range(1, 15), m):
            check((0,) + rest)
            count += 1
        print('degree', m, 'tested', count)
