"""Necessary conditions for a weighted triangle with all corners of weight two.

Usage: python3 experiments/107/triangulo.py 15 > triangle.cnf
The interior points are in positive angular order from corner zero.
"""
from itertools import combinations, product
import sys


def clauses(n):
    variables = {}
    formula = []

    def x(*args):
        if args not in variables:
            variables[args] = len(variables) + 1
        return variables[args]

    def rank(i, k, r):
        return x("rank", i, k, r)

    for i, j in combinations(range(n), 2):
        formula.append([x(i, j, k) for k in range(3)])
        for k, l in combinations(range(3), 2):
            formula.append([-x(i, j, k), -x(i, j, l)])
        for k in range(3):
            # A pair of colour k goes from a to b in the order of k,
            # and from b to a in both other angular orders.
            a, b = (i, j) if k == 0 else (j, i)
            e = x(i, j, k)
            formula.extend([[-e, rank(b, k, 1)], [-e, -rank(a, k, 3)],
                            [-e, rank(a, (k-1) % 3, 1)],
                            [-e, -rank(b, (k+1) % 3, 3)]])
            for r in (1, 2):
                formula.append([-e, -rank(a, k, r), rank(b, k, r+1)])
    for i in range(n):
        for k in range(3):
            for r in (1, 2):
                formula.append([-rank(i, k, r+1), rank(i, k, r)])

    for i, j, k in combinations(range(n), 3):
        for a, b, c in product(range(3), repeat=3):
            # For observer 1 or 2, compare the signs of ij, ik, jk.
            if any((a == z) == (c == z) != (b == z) for z in (1, 2)):
                formula.append([-x(i, j, a), -x(i, k, b), -x(j, k, c)])
        o = x("ori", i, j, k)
        formula.extend([[x(i, j, 2), x(j, k, 1), o],
                        [-x(i, j, 2), -o], [-x(j, k, 1), -o]])

    for q in combinations(range(n), 4):
        w = [x("ori", *t) for t in combinations(q, 3)]
        for a, b, c in combinations(w, 3):
            formula.extend([[a, -b, c], [-a, b, -c]])

    # Cup, cap and their extendible prefixes. All lengths count edges.
    def cup(i, j, r):
        return x("cup", i, j, r)

    def cap(i, j, r):
        return x("cap", i, j, r)

    def free(i, j, r):
        return x("free", i, j, r)

    def two(i, j, r):
        return x("two", i, j, r)

    for i, j in combinations(range(n), 2):
        formula.extend([[cup(i, j, 1)], [cap(i, j, 1)],
                        [x(i, j, 2), free(i, j, 1)],
                        [-x(i, j, 2), two(i, j, 1)]])
        for r in range(1, 4):
            formula.append([-cup(i, j, r), -cap(i, j, 7-r)])
        formula.append([-cup(i, j, 4)])

    for i, j, k in combinations(range(n), 3):
        for r in range(1, 4):
            formula.extend([[-free(i, j, r), -x(j, k, 0), free(i, k, r+1)],
                            [-free(i, j, r), x(j, k, 1), cup(i, k, r+1)]])
        for r in range(1, 6):
            formula.extend([[-two(i, j, r), -x(j, k, 2), two(i, k, r+1)],
                            [-two(i, j, r), cap(i, k, r+1)],
                            [-cap(i, j, r), -x(j, k, 1), cap(i, k, r+1)]])
    return variables, formula


if __name__ == "__main__":
    variables, formula = clauses(int(sys.argv[1]))
    print("p cnf", len(variables), len(formula))
    for row in formula:
        print(*row, 0)
