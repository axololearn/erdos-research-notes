"""Finite checks for notes/44/arboles.md. Standard library, Python 3.10+."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import comb


def tree(n, code):
    # Prüfer encoding.
    left = set(range(n))
    for i, parent in enumerate(code):
        x = min(left.difference(code[i:]))
        left.remove(x)
        yield x, parent
    if len(left) == 2:
        yield tuple(sorted(left))


def check(n, code):
    edges = list(tree(n, code))
    neighbors = [set() for _ in range(n)]
    for i, j in edges:
        neighbors[i].add(j)
        neighbors[j].add(i)

    @lru_cache(maxsize=None)
    def message(i, j):
        return not any(message(k, i) for k in neighbors[i] if k != j)

    charged = sum(any(message(y, x) for y in neighbors[x]) for x in range(n))
    mutual = sum(message(i, j) and message(j, i) for i, j in edges)
    masks = [(1 << i) | (1 << j) for i, j in edges]
    optimum = min(s.bit_count() for s in range(1 << n)
                  if all(s & pair for pair in masks))
    assert optimum == charged - mutual
    assert 2 * optimum == sum(min(2, sum(message(y, x) for y in neighbors[x]))
                               for x in range(n))


def lower_bound(length):
    return sum(Q(1, 2 ** (i + j + 2) * i * (i + j + 1) * comb(i + j, i))
               for i in range(1, length + 1) for j in range(length + 1))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    count = 0
    for n in range(1, 8):
        for code in product(range(n), repeat=max(0, n - 2)):
            check(n, code)
            count += 1
    print("labelled trees", count)
    b = lower_bound(12)
    assert b > Q(93, 1000)
    print("lower bound", b)
