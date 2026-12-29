"""Small instances and integer comparisons for notes/761/tuplas.md §8."""
from collections import Counter
from math import comb
from ternas import alphabet

# OEIS A000372 up to index 9.
D = [2, 3, 6, 20, 168, 7581, 7828354, 2414682040998,
     56130437228687557907788, 286386577668298411128469151667598498812366]


def next_ideals(poset, start=0, taken=frozenset()):
    # Input order is nonincreasing in size. Choose the next maximal element.
    yield taken
    for j in range(start, len(poset)):
        if j not in taken:
            lower = frozenset(i for i, x in enumerate(poset) if x <= poset[j])
            yield from next_ideals(poset, j + 1, taken | lower)


def chains(poset):
    stacks = []
    for x in poset:
        for chain in stacks:
            if x < chain[-1]:
                chain.append(x)
                break
        else:
            stacks.append([x])
    assert sum(map(len, stacks)) == len(poset)
    return len(stacks)


def main():
    I = [i for i, _ in alphabet(3)]
    assert len(I) == 20 and chains(I) == 4
    J = list(next_ideals(I))
    assert len(J) == len(set(J)) == 84
    assert Counter(map(len, J))[8] == 7
    assert sum(len(i) == 8 for i, _ in alphabet(4)) == 24
    assert sum(len(i) == 16 for i, _ in alphabet(5)) == 621
    assert 84 * (1 + 16 * 420 * 25) < 2**24
    # Use (2 + sqrt(2))^2 = 6 + 4 sqrt(2) < 35/3 exactly.
    assert 2 * 12**2 < 17**2 and 3 * 3 * 4 * 35 == 420 * 3
    for q in range(6, 10):
        a = D[q]
        b = D[q + 1] if q < 9 else 2**252
        # ceil(log2(2b)) <= bit_length(b)+1
        assert 2*b > a*(2 + 16 * 7 * q * comb(q, q//2) * (b.bit_length()+1))
    assert sum(comb(1024, i) for i in range(34)) < 2**207
    for q in range(5, 10):
        assert (2**(q+1)+1) * 2 * D[q] <= 2**comb(q+1,(q+1)//2)
    assert comb(24, 12) > 2 * 2**20
    print("OK")


if __name__ == "__main__":
    main()
