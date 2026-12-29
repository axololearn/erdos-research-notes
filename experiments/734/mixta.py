"""Dos tamaños macroscópicos en dos plantillas de Frobenius."""
from collections import Counter
from itertools import combinations
from dos_opciones import multiply


def check(polynomial):
    q = 1 << (polynomial.bit_length()-1)
    field = range(q)
    mul = lambda x, y: multiply(x, y, polynomial)
    covered = set()
    sizes = Counter()

    def add(block):
        sizes[len(block)] += 1
        for pair in combinations(sorted(block),2):
            assert pair not in covered
            covered.add(pair)

    for a in field:
        add([(a,z) for z in field])
    for s in field:
        if s == 0 or s&1:
            for c in field:
                add([(x, mul(s,x)^c) for x in field])
    for t in range(1,q):
        for c in field:
            for bit in (0,1):
                add([(x, mul(t,mul(x,x))^c) for x in field if (mul(t,x)&1) == bit])
    assert len(covered) == q*q*(q*q-1)//2
    assert sizes == {q:q*(q//2+2), q//2:2*q*(q-1)}
    print(q, dict(sizes), len(covered))


if __name__ == "__main__":
    for polynomial in (0b111,0b1011,0b10011,0b100101):
        check(polynomial)
