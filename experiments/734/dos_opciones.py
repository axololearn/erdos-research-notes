"""Verificación finita por enumeración directa. Python 3, sin dependencias."""
from collections import Counter
from itertools import combinations, product


def multiply(a, b, polynomial):
    """Producto binario módulo el polinomio irreducible indicado."""
    result = 0
    top = 1 << (polynomial.bit_length() - 1)
    while b:
        if b & 1:
            result ^= a
        a <<= 1
        if a & top:
            a ^= polynomial
        b >>= 1
    return result


def check_weak_reading():
    values = [0, 0, 1, 1]
    active = [1, 0, 0, 1]
    assert Counter(v for v, f in zip(values, active) if f) == {0: 1, 1: 1}
    assert active[1] + active[2] == 0
    print("Z4: la lectura por un solo representante de cada fibra falla en h=1")


def check_design(polynomial, m, s):
    r = 1 << (polynomial.bit_length() - 1)
    assert 3 <= m <= r and m & (m-1) == 0 and 0 <= s <= min(m, r//m)
    assert all({multiply(x, u, polynomial) for x in range(r)} == set(range(r))
               for u in range(1, r))
    elements = list(product([0, 1], range(r)))
    supports = {(b, x): set(range(m)) if not b else set() for b, x in elements}
    for j in range(s):
        z = j*m
        supports[0, z ^ j].remove(j)
        for k in range(m):
            if k == j:
                continue
            assert not supports[1, z ^ k]
            supports[1, z ^ k] = {j, k}
    assert sum(len(a) == m for a in supports.values()) == r-s

    def label(i, h):
        b, x = h
        return multiply(i, x ^ (i if b else 0), polynomial)

    for i, j in combinations(range(m), 2):
        for b, x in elements:
            h = (b, x)
            partner = (1-b, x ^ i ^ j)
            p = label(i, h) ^ label(j, h)
            fibre = {u for u in elements if label(i, u) ^ label(j, u) == p}
            assert fibre == {h, partner}
            assert sum({i, j} <= supports[u] for u in fibre) == 1
    covered = set()
    sizes = Counter()

    def insert(block):
        if len(block) < 2:
            return
        sizes[len(block)] += 1
        for pair in combinations(sorted(block), 2):
            assert pair not in covered
            covered.add(pair)

    for h in elements:
        for z in range(r):
            insert([(i, label(i, h) ^ z) for i in supports[h]])
    for i in range(m):
        insert([(i, y) for y in range(r)])
    n = m*r
    assert len(covered) == n*(n-1)//2
    print(f"q={2*r}, m={m}, s={s}, completas={r-s}, pares={len(covered)}, tamaños={dict(sizes)}")


if __name__ == "__main__":
    check_weak_reading()
    for polynomial in (0b111, 0b1011, 0b10011, 0b100101):
        r = 1 << (polynomial.bit_length()-1)
        m = r
        while m >= 4:
            for s in range(min(m, r//m)+1):
                check_design(polynomial, m, s)
            m //= 2
