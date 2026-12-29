"""Comprobaciones exactas para espectro.md, signos.md y frontera.md.

Desde la raíz, python3 -I -B experiments/600/check_growth.py
"""
from fractions import Fraction as F
from itertools import combinations, product


if not __debug__:
    raise RuntimeError("Se necesitan las aserciones de Python")


def edge(i, j):
    assert i != j
    return (i, j) if i < j else (j, i)


def witness_counts(edges, n):
    neighbors = [set() for _ in range(n)]
    for i, j in edges:
        neighbors[i].add(j)
        neighbors[j].add(i)
    return [len(neighbors[i] & neighbors[j]) for i, j in edges]


def check_rounding(edges, x):
    # x son los numeradores de las partes fraccionarias, en tercios.
    k = len(x)
    goal = sum(x)

    def objective():
        return 2*sum((3+x[a])*(3+x[b]) for a, b in edges)

    initial = objective()
    while True:
        support = [i for i in range(k) if 0 < x[i] < 3]
        pair = next((e for e in combinations(support, 2) if e not in edges), None)
        if pair is None:
            break
        a, b = pair
        total = x[a]+x[b]
        before = objective()
        x[a] = min(total, 3)
        x[b] = total-x[a]
        if objective() < before:
            x[a], x[b] = x[b], x[a]
        assert objective() >= before
    assert len(support) <= 3
    cost = objective()
    if support:
        l, rem = divmod(sum(x[i] for i in support), 3)
        assert not rem and 1 <= l < len(support)

        def external(i):
            return sum(3+x[j] for j in range(k)
                       if j not in support and edge(i, j) in edges)

        for r, i in enumerate(sorted(support, key=external, reverse=True)):
            x[i] = 3 if r < l else 0
    assert set(x) <= {0, 3} and sum(x) == goal
    assert objective() >= initial-6  # 9 por el denominador cuadrado.
    return cost-objective()


def test_rounding():
    total = graphs = max_loss = 0
    for n in range(3, 7):
        pairs = list(combinations(range(n), 2))
        inputs = [v for v in product(range(4), repeat=n) if sum(v) % 3 == 0]
        for mask in range(1, 1 << len(pairs)):
            edges = {e for i, e in enumerate(pairs) if mask >> i & 1}
            if set(witness_counts(edges, n)) != {1}:
                continue
            graphs += 1
            for x in inputs:
                max_loss = max(max_loss, check_rounding(edges, list(x)))
                total += 1
    assert max_loss == 6
    print(f"Grafos={graphs}, pesos={total}, máxima pérdida final={F(max_loss,9)}")


def test_blocks():
    def join(left, right):
        return {edge(i, j) for i in left for j in right}

    def complete(a, b, c):
        return join(a, b) | join(b, c) | join(c, a)

    counts = []
    for mode in range(4):
        a, b, c = range(4 if mode else 2), range(4, 8 if mode > 1 else 6), \
            range(8, 12 if mode == 3 else 10)
        if mode == 0:
            edges = complete(a,b,c)
        elif mode == 1:
            edges = join(b,c) | join(a[:2],b) | join(a[2:],c)
            edges |= {edge(a[i], c[i]) for i in range(2)}
            edges |= {edge(a[i+2], b[i]) for i in range(2)}
        elif mode == 2:
            edges = join(c,a) | join(c,b)
            edges |= {edge(a[i], b[(i+r)%4]) for i in range(4) for r in range(2)}
        else:
            edges = complete(a[:2],b[:2],c[:2]) | complete(a[2:],b[2:],c[2:])
        assert set(witness_counts(edges,12)) <= {1,2}
        assert len(edges) >= 2*(len(a)+len(b)+len(c))
        counts.append(len(edges))
    assert counts == [12,16,24,24]
    print("Aristas de las cuatro piezas:", counts)


def test_signs():
    # 2/pi > 7/11; se descuenta el coste de centrar y el factor cuatro
    # de usar (S-media)/2. En la segunda rama se controla también la media.
    a = F(7,11)*F(1,10)/24 - F(1,900) - F(4,10**6)
    b = F(7,11)*(F(99,100)-F(11,10)*F(68,100))/36 - F(1,900)-F(4,10**6)
    assert F(1,20)+F(57,100)*F(1101,1000) < F(68,100)
    assert F(11,10)*F(68,100)/36 + F(1,900) < 1
    assert min(a,b)/4 >= F(1,3000)
    print("Coeficientes de las dos ramas tras centrar:", a/4, b/4)


if __name__ == "__main__":
    test_signs()
    test_blocks()
    test_rounding()
