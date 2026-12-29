"""Controles finitos para ruedas, descenso sesgado y tablas de signos del 600."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb


def triangles(rim, expected):
    edges = set()

    def put(x, y):
        edges.add(tuple(sorted((x, y))))

    for x, y, c in rim:
        put(x, y)
        put(-c-1, x)
        put(-c-1, y)
    assert len(edges) == 3 * expected
    points = {u for e in edges for u in e}
    for u, v in edges:
        count = sum(tuple(sorted((u, z))) in edges and
                    tuple(sorted((v, z))) in edges for z in points)
        assert count == 1


def special():
    # Cada índice 2i+j representa la copia j de la posición i.
    path = [(0, 2, 0), (1, 3, 1), (3, 4, 0), (5, 6, 0), (5, 7, 1)]
    signs = set()
    for flip in product([0, 1], repeat=5):
        row = [(a ^ flip[a//2], b ^ flip[b//2], c ^ flip[4]) for a, b, c in path]
        triangles(row, 5)
        signs.add((flip[4] ^ flip[0], flip[0] ^ flip[1],
                   1 ^ flip[1] ^ flip[2], flip[4] ^ flip[3]))
    assert len(signs) == 16
    for k, string, count in [(4, "11011010", 5), (7, "11011011011010", 9)]:
        def slot(i):
            return 2*(i % k) + (i % (2*k))//k
        rim = [(slot(i), slot(i+1), int(string[i-1]))
               for i in range(2*k) if string[i] == "1"]
        possible = set()
        for flip in product([0, 1], repeat=k):
            row = [(a ^ flip[a//2], b ^ flip[b//2], c) for a, b, c in rim]
            triangles(row, count)
            sig = tuple(flip[i] ^ flip[(i+1) % k] ^ int(i+1 == k) for i in range(k))
            assert sum(sig) % 2
            assert all((a ^ b) % 2 == sig[a//2] for a, b, c in row)
            possible.add(sig)
        assert len(possible) == 2**(k-1)
    print("Perfiles de salida de camino y ruedas", len(signs), 8, 64)


def walk(m):
    total = sum(comb(m, j)*5**j*7**(m-j)*max(0, 1+2*j-m) for j in range(m+1))
    return F(8*total, 3*12**m)


def diagonal():
    for m in range(160):
        assert walk(m) <= F(270 if m % 2 == 0 else 247, 100)
        if m >= 14:
            assert walk(m) <= F(249, 100)
        if m >= 7:
            assert walk(m+2) <= walk(m)
    assert (1 << 13)*F(5, 6)**80 < F(4, 1000)
    n = 160
    c = [walk(j) for j in range(n+1)]
    bounds = [F(8, 3), F(68, 27), F(8, 3)*(1-F(1, 9)+F(7, 36)**2)]
    trials = 0
    margins = []
    for a in range(n+1):
        da = sum(comb(a, j)*2**(a-j)*c[j] for j in range(a+1))/3**a
        cap = bounds[a] if a < 3 else F(259 if a < 80 else 250, 100)
        assert da <= cap
        qa = F(8, 3)*F(2, 3)**a
        for l in range(max(0, 14-a), n+1-a):
            r = a+l
            base = (1+2*a)*qa if not l else min(8, 8*qa)
            for k in {0, a}:
                s = F(1, 27)+F(5, r)*(1+F(k, 2)+2*l)
                deficit = base + (cap-qa if k else 0)
                margins.append(s-deficit)
                trials += 1
    assert min(margins) > 0
    print("Presupuestos de extremos", trials, "margen mínimo", min(margins))


def orientations(n=5):
    pairs = list(combinations(range(n), 2))
    total = 0
    for values in product([-1, 0, 1], repeat=len(pairs)):
        rows = [[] for _ in range(n)]
        for (x, y), s in zip(pairs, values):
            rows[x].append(s)
            rows[y].append(-s)
        bad = sum(1+row.count(0) for row in rows)
        rare = sum(min(row.count(1), row.count(-1)) for row in rows)
        assert n*n <= 2*bad+4*rare
        total += 1
    print("Orientaciones parciales", total)


if __name__ == "__main__":
    special()
    diagonal()
    orientations()
