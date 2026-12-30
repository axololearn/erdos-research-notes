"""Exact lower bound for the density of disjoint binary block identities."""
from fractions import Fraction
from itertools import product


def values(a):
    if a == 0:
        return {0}
    # Redundant expansions of a, with e_j = 0, 1 or 2.
    return {2*s + a-e for e in range(a % 2, min(a, 2)+1, 2)
            for s in values((a-e)//2)}


def density(d):
    residues = {(2-s) % d for s in values(d-1)}
    power, period, hits = 1, 0, 0
    while True:
        power = (2*power) % d
        period += 1
        hits += int(power in residues)
        if power == 1:
            return Fraction(hits, period)


def main():
    # Check the recursion by direct enumeration of small vectors.
    for a in range(1, 24):
        direct = {sum(i * (1 << i)*v for i, v in enumerate(e))
                  for e in product(range(3), repeat=a.bit_length())
                  if sum((1 << i)*v for i, v in enumerate(e)) == a}
        if values(a) != direct:
            raise AssertionError((a,values(a), direct))
    total = Fraction(1)  # d=1
    for d in range(3, 4096, 2):
        total += density(d)
        if (d+1) & d == 0:
            print('up to', d, 'millionths rounded down', int(total*10**6))
    if total <= 123:
        raise AssertionError(total)


if __name__ == '__main__':
    main()
