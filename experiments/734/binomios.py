"""Diseños por binomios, comprobación exhaustiva de los cocientes."""
from collections import Counter
from itertools import product
from math import gcd
from dos_opciones import multiply


def verify(polynomial, m, exponent, second):
    q = 1 << (polynomial.bit_length()-1)
    h = q-1
    group = range(1, q)
    assert all(gcd(j, h)==1 for j in [exponent, second, exponent-second])
    table = [[multiply(x, y, polynomial) for y in range(q)] for x in range(q)]
    assert all(set(table[x][1:]) == set(group) for x in group)
    def power(x, j):
        v = 1
        for _ in range(j % h):
            v = table[v][x]
        return v
    inv = [None]+[power(x, -1) for x in group]
    columns = [[[] for _ in range(m)] for _ in range(q+2)]
    for i in range(m):
        a, b = i+1, 1
        for z in group:
            col = table[a][power(z, exponent)] ^ table[b][power(z, second)]
            columns[col][i].append(z)
        columns[q][i].append(power(a, -pow(exponent, -1, h)))
        columns[q+1][i].append(power(b, -pow(second, -1, h)))
    count = 0
    for i, j in product(range(m), repeat=2):
        matches = Counter(table[y][inv[x]] for c in columns
                          for x in c[i] for y in c[j] if i != j or x != y)
        assert matches == Counter(v for v in group if i != j or v != 1)
        count += len(matches)
    sizes = [sum(map(len, c)) for c in columns]
    assert sum((k-m)**2 for k in sizes[:q]) == m*(h+1-m)
    hist = Counter(k for k in sizes if k >= 2)
    assert sum(k*(k-1)*h*v for k, v in hist.items()) == m*h*(m*h-1)
    print(f"q={q} m={m} e={exponent} d={second} cocientes={count} semillas={sorted(hist.items())}")


if __name__ == '__main__':
    for polynomial in [0b1011, 0b10011, 0b100101, 0b1000011]:
        q = 1 << (polynomial.bit_length()-1)
        for m in (q//2, q-1):
            for e,d in [(1,-1), (1,2), (2,3)]:
                if gcd(3,q-1)==1 or d!=3:
                    verify(polynomial, m, e, d)
