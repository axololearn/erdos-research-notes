"""Finite checks for notes/810/laminar.md. Python 3, standard library."""
from math import ceil, log, sqrt

a, b = 1.0, 2.0
for _ in range(60):
    t = (a + b) / 2
    if log(t) + 2 / (3*t) < 1:
        a = t
    else:
        b = t
tau = (a + b) / 2
C = (1 - 1 / (3*tau)) / tau


def parameters(m, n, q):
    lam = sqrt(C*m*q/n)
    L, S = ceil(lam), int(tau*lam)
    k = 0
    while (2 << k) ** 2 * S <= min(m, q):
        k += 1
    blocks = m // (S << k)
    assert L <= S and blocks
    return L, S, k, blocks


def counts(m, n, q, fast=False):
    L, S, k, blocks = parameters(m, n, q)
    B = blocks << k
    columns = B * (q//L) - sum((B >> j) * (q//(S << j))
                                  for j in range(1, k+1))
    if fast:
        return columns, L, S, B
    edges = B * (L*(q//L) + sum(q//s for s in range(L+1, S+1)))
    return columns, edges


def make(m, n, q):
    L, S, k, blocks = parameters(m, n, q)
    columns = []

    def visit(first, size, parents):
        colors = set(range(q))
        for col in parents:
            for x in range(first, first+size):
                colors.remove(col[x])
        cols = []
        for _ in range(q//size - len(parents)):
            cols.append({x: colors.pop() for x in range(first, first+size)})
        columns.extend(cols)
        if size > S:
            for child in [first, first + size//2]:
                visit(child, size//2, parents+cols)
        elif size > L:
            visit(first, size-1, parents+cols)

    for i in range(blocks):
        visit(i*(S << k), S << k, [])
    assert (len(columns), sum(map(len, columns))) == counts(m, n, q)
    columns.sort(key=len, reverse=True)
    columns = columns[:n] + [{} for _ in range(n-len(columns))]
    mates = [[] for _ in range(q)]
    for y, col in enumerate(columns):
        for x, color in col.items():
            assert 0 <= x < m
            for u, v in mates[color]:
                assert x != u and y != v
                assert x not in columns[v] or u not in col
            mates[color].append((x, y))
        for other in columns[:y]:
            A, B = col.keys(), other.keys()
            assert A <= B or A >= B or not (A & B)
    e = sum(map(len, columns))
    assert e <= 2*sqrt(C*m*n*q)
    return e


if __name__ == "__main__":
    for pars in [(24, 24, 24), (50, 70, 60), (77, 53, 90),
                 (135, 135, 135), (256, 256, 256), (615, 615, 615)]:
        print("Explicit colouring", *pars, make(*pars))
    for i in [3, 4, 6, 8, 10, 12]:
        n = 10**i
        cols, edges = counts(n, n, n)
        print("Before trimming", n, round(cols/n, 7), round(edges/n**1.5, 7))
    print("Limit", 2*sqrt(C))
