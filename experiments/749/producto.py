"""Exhaustive ordered sums and short differences in the two-digit model."""
from collections import Counter


def test(p):
    s = [2 * p * j + (j*j % p) for j in range(p)]
    block = sorted(i + 4*p*p*j for i in s for j in s)
    assert len(block) == len(set(block)) == p*p
    assert max(block) < 8*p**4
    top = max(Counter(a+b for a in block for b in block).values())
    assert top == 4
    freq = Counter(a-b for a in block for b in block if 0 < a-b <= p**3)
    assert len(freq) == p*(p-1)//2
    assert set(freq.values()) == {p}
    energy = sum(x*x for x in freq.values())
    assert 2*energy == p**3*(p-1)
    print(p, len(block), top, len(freq), max(freq.values()), energy)


if __name__ == "__main__":
    print("p size peak gaps repeats energy")
    for prime in (3, 5, 7, 11, 13, 17, 19, 23):
        test(prime)
