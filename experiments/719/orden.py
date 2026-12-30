"""Comprueba las densidades y la exclusión de filas por tipos de color."""
from itertools import product
from math import comb

for r, words, count in [
    (3, "021 102 111 210", 15),
    (4, "103 112 121 130 211 310", 48),
    (5, "104 113 122 131 140 221 302 311 410", 145),
]:
    types = {tuple(map(int, z)) for z in words.split()}
    assert all(sum(z) == r for z in types)
    assert sum(comb(r, a) * comb(r-a, b) for a, b, c in types) == count
    for p in product(range(r+2), repeat=3):
        if sum(p) == r+1:
            assert any(tuple(x - (i == j) for i, x in enumerate(p)) not in types
                       for j in range(3) if p[j] > 0)
    print(r, count, 3**r)
