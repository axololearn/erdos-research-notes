"""Small checks of the local overlap budgets of copias §§2 and 7."""
from collections import Counter
from fractions import Fraction
from math import gcd, lcm, prod


def primes(limit):
    return [p for p in range(2, limit+1) if all(p % i for i in range(2, p))]


def check(condition):
    if not condition:
        raise ArithmeticError("inconsistent local budget")


def overlap():
    D = 24
    family = [(h, a, D//h) for h in (2, 4, 6, 8)
              for a in range(-48, 49) if gcd(a, D//h) == 1]
    fractions = {Fraction(-a, q)+i*h for h, a, q in family for i in (-1, 0, 1)}
    bad, good = [], []
    totals = Counter()
    for p in primes(400) + primes(3000)[-4:]:
        if p <= 8:
            continue
        residues = {f.numerator * pow(f.denominator, -1, p) % p for f in fractions}
        (good if len(residues) == len(fractions) else bad).append(p)
        if p in bad:
            continue
        for t in range(p):
            hits = Counter()
            for h, a, q in family:
                root = -a * pow(q, -1, p) % p
                first = {t, (t-h) % p}
                second = {root, (root-h) % p}
                if first & second:
                    hits[h] += len(first & second)
            check(len(hits) <= 1)
            weight = sum(hits.values())
            check(weight <= 4)
            totals[weight] += 1
    check(good and bad and totals[4])
    print("copies, excluded, retained, overlap counts",
          len(family), len(bad), len(good), sorted(totals.items()))


def exception():
    H = 8
    D = lcm(*range(1, H+1)) * prod(primes(H))
    P = primes(127)
    for h in range(2, H+1, 2):
        q = D//h
        pairs = 0
        for i in range(1, 10001-h):
            if any(i*(i+h) % p == 0 for p in P):
                continue
            pairs += 1
            for p in P:
                b = int(p <= H)
                check((q*i-b) * (q*i+D-b) % p != 0)
        check(pairs > 0)
        print("gap, common difference, hits", h, D, pairs)


if __name__ == "__main__":
    overlap()
    exception()
