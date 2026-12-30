"""Small exact checks of the CRT sampling and the Chebyshev coefficient cost."""
from itertools import combinations
from math import prod


def sampling():
    primes = (7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47)
    bound = 7 * 11 * 13
    samples = list(combinations(primes, 3))
    assert all(prod(sample) >= bound for sample in samples)
    for width in (1, 2, 3, 4):
        seen = {sample: set() for sample in samples}
        admissible = 0
        for h in range(bound):
            passes = [p for p in primes if min(h % p, (-h) % p) <= width]
            if len(passes) * 2 < len(primes):
                continue
            admissible += 1
            votes = 0
            for sample in combinations(passes, 3):
                residues = tuple(h % p for p in sample)
                assert residues not in seen[sample]
                seen[sample].add(residues)
                votes += 1
            assert votes * 3**3 >= len(samples)
        assert admissible <= 3**3 * (2 * width + 1)**3
        print(width, admissible, sum(map(len, seen.values())))


def chebyshev():
    a, b = [1], [0, 1]
    for n in range(2, 1001):
        c = [0] + [2 * x for x in b]
        for i, x in enumerate(a):
            c[i] -= x
        assert sum(map(abs, c)) <= 3**n
        a, b = b, c
    print("Chebyshev", n)


if __name__ == "__main__":
    sampling()
    chebyshev()
