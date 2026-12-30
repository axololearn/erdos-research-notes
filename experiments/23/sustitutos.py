"""Comprobación separada de los dos intercambios. Entrada graph6 por filas."""
from itertools import combinations
import sys


def decode(row):
    words = [x-63 for x in row.strip()]
    n = words[0]
    if not 1 <= n <= 62:
        raise ValueError(row)
    edges = set()
    for t, (i, j) in enumerate((i, j) for j in range(n) for i in range(j)):
        if words[t//6+1] >> (5-t%6) & 1:
            edges.add((i, j))
    nb = [set() for _ in range(n)]
    for i, j in edges:
        nb[i].add(j)
        nb[j].add(i)
    if any(nb[i] & nb[j] for i, j in edges):
        raise ValueError("triángulo")
    return nb, edges


def cycles(nb):
    def extend(path):
        if len(path) == 5:
            if path[0] in nb[path[-1]] and path[1] < path[-1]:
                yield path
            return
        for u in nb[path[-1]]:
            if u > path[0] and u not in path:
                yield from extend(path+[u])
    for x in range(len(nb)):
        yield from extend([x])


def test(nb, edges):
    # También se comprueban ponderaciones no uniformes. La simetría
    # diedral conserva cada término, de modo que basta un orden por ciclo.
    n = len(nb)
    w = list(range(1, n+1))
    count = 0
    r1 = r2 = 0
    for cyc in cycles(nb):
        count += 1
        mass = 1
        for x in cyc:
            mass *= w[x]
        label = []
        cuts = []
        for u in range(n):
            pat = frozenset(i for i, x in enumerate(cyc) if x in nb[u])
            label.append(pat)
            if not pat:
                cuts.append(set(range(5)))
            elif len(pat) == 2:
                cuts.append(pat)
            else:
                i, = pat
                cuts.append(set(range(5))-{(i-1)%5, (i+1)%5})
        for x, y in combinations(range(n), 2):
            a, b = label[x], label[y]
            if len(a) < len(b):
                a, b = b, a
            if not a.isdisjoint(b):
                continue
            m = mass*w[x]*w[y]
            edge = (x, y) in edges
            if len(a) == 2 and len(b) == 2:
                r1 -= 2*m*(not edge)
                cost = 1
            elif len(a) == 2 and len(b) == 1:
                i, = b
                if {(i-1)%5, (i+1)%5} == a:
                    r2 += m*(not edge)
                    cost = 0
                else:
                    r1 += m*edge
                    cost = 2
            elif len(a) == 2:
                r2 -= m*edge
                cost = 2
            elif len(b) == 1:
                i, = a
                j, = b
                cost = 1 if (i-j)%5 in (1,4) else 3
            else:
                cost = 3 if a else 5
            if edge and cost != 5-len(cuts[x]^cuts[y]):
                raise ArithmeticError("distancia")
    if r1 or r2:
        raise ArithmeticError((edges, r1, r2))
    return count


if __name__ == '__main__':
    total = nonempty = pentagons = 0
    for row in sys.stdin.buffer:
        c = test(*decode(row))
        total += 1
        nonempty += int(c > 0)
        pentagons += c
    print(total, nonempty, pentagons)
