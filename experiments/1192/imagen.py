"""Exhaustive images in the indicated small prime fields, up to translations."""
from collections import Counter
from itertools import combinations_with_replacement, product
from math import prod


def degree_columns(q, d, b):
    points = list(product(range(q), repeat=d))
    exps = [alpha for alpha in product(range(q), repeat=d) if 0 < sum(alpha) <= b]
    monomials = [[prod(x[i] ** e for i, e in enumerate(alpha)) % q
                  for alpha in exps] for x in points]
    return [tuple(sum(a * b for a, b in zip(coeffs, row)) % q for row in monomials)
            for coeffs in product(range(q), repeat=len(exps))]


def census(q, d, b):
    cols = degree_columns(q, d, b)
    # Repeated rows or reordered rows are allowed. This is a histogram over multisets.
    hist = Counter(q**d - len(set(zip(*rows)))
                   for rows in combinations_with_replacement(cols, d))
    c = (d * (q-1) + b - 1) // b
    k, s = divmod(c, q-1)
    bound = ((s+1) * q**k + 1) // 2
    minimum = min(x for x in hist if x)
    assert minimum >= bound
    assert minimum <= q**((d+b-1)//b)-1
    if d % b == 0 and q >= 3 and d - d//b >= 2:
        assert minimum >= (q-1) * q**(d//b-1)
    print(f"q={q} d={d} b={b} tuples={sum(hist.values())} first={minimum} bound={bound}")


if __name__ == "__main__":
    for case in ((2, 3, 2), (3, 2, 2), (3, 2, 3), (5, 2, 2)):
        census(*case)
