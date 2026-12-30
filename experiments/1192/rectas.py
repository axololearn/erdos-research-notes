"""Checks for the equidistribution and four-line arguments. Standard library only."""
from itertools import product
from collections import Counter
from fractions import Fraction


def uniform(a, p):
    return sum(len(set(Counter((y-m*x) % p for x, y in a).values())) == 1
               and len({(y-m*x) % p for x, y in a}) == p for m in range(p))


def check(p):
    q = {x*x % p for x in range(1, p)}
    lines = [(x, x if x in q else -x) for x in range(p)]
    parabola = [(x, x*x % p) for x in range(p)]
    assert uniform(lines, p) == (p-3)//2
    assert uniform(parabola, p) == 0
    # Two vertical translates of the first graph. Verify the weighted interpolation input.
    a = lines + [(x, (y+1) % p) for x, y in lines]
    assert uniform(a, p) == (p-3)//2
    for i in range((p-1)//2):
        for j in range((p-1)//2-i):
            assert sum(pow(x, i, p)*pow(y, j, p) for x, y in a) % p == 0

    # F(m,b) for y=x², evaluated on the lines through (u,0).
    # Center by 1/2 and multiply by 2 to use integer arithmetic.
    row = []
    for m in range(p):
        meets = {(x*x-m*x) % p for x in range(p)}
        row.append([1 if (-m*u) % p not in meets else -1 for u in range(p)])
    z = sum(sum(x*y for x, y in zip(r, s))**2 for r in row for s in row)
    assert 0 <= z <= p**4
    weighted = sum(row[i][j] for i in q for j in q)
    assert weighted**4 <= z*p**4
    # Expand the rectangle average directly at the first two primes.
    if p <= 13:
        assert z == sum(row[i][k]*row[j][k]*row[i][l]*row[j][l]
                        for i, j, k, l in product(range(p), repeat=4))
    print(p, uniform(lines, p), uniform(a, p), Fraction(z, 16*p**4))


if __name__ == "__main__":
    print("prime, slopes (one graph), slopes (two graphs), centered rectangle")
    for prime in (7, 13, 23, 47, 97, 149):
        check(prime)
