"""Controles finitos de multiplicidad y de dos saltos desde una posición común."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import permutations, product

from busca_ternaria import primes, solve


if not __debug__:
    raise RuntimeError("Se necesitan las aserciones")

BASE = 10**8


@lru_cache(maxsize=None)
def upper(k, den):
    """Menor entero t tal que t/BASE >= k**(1 - 1/den), con enteros."""
    target = BASE**den * k**(den - 1)
    a, b = 0, k * BASE
    while b - a > 1:
        mid = (a + b) // 2
        if mid**den >= target:
            b = mid
        else:
            a = mid
    assert (b - 1)**den < target <= b**den
    return b


def check(pairs):
    sizes = [len({a for a, _ in pairs}), len({b for _, b in pairs}),
             len({a + b for a, b in pairs}), len({a + 2*b for a, b in pairs})]
    fibers = Counter(b - a for a, b in pairs)
    max_degree = max(fibers.values())
    for den, m in [(6, 3), (4, 4)]:
        n = max(sizes[:m])
        assert len(pairs)**den <= n**(2*den-1) * max_degree
        lhs = sum(upper(k, den) for k in fibers.values())
        assert lhs**den <= BASE**den * n**(2*den-1)
    return sizes, fibers


def squares():
    grid = list(product(range(4), repeat=2))
    failed_15 = 0
    repeated = 0
    for mask in range(1, 1 << len(grid)):
        pairs = {v for i, v in enumerate(grid) if mask >> i & 1}
        sizes, fibers = check(pairs)
        repeated += max(fibers.values()) > 1
        failed_15 += len(fibers)**2 > max(sizes[:3])**3
    assert failed_15
    print("cuadrícula", 2**len(grid)-1, "repetidas", repeated,
          "fallos exponente 3/2 con tres entradas", failed_15)
    example = set(permutations((0, 1, 3), 2))
    sizes, fibers = check(example)
    assert max(sizes[:3]) == 3 and len(fibers) == 6
    print("ejemplo", sorted(example), "entradas", sizes[:3], "salida", sorted(fibers))


def transitions():
    rows = solve(773, 579, [2, 6, -18, 54, 162], primes(773))
    by_center = defaultdict(list)
    union = set()
    for p, (a, x, b) in rows.items():
        assert x-a == b-x == p
        by_center[x].append(p)
        union.update((a, x, b))
    assert len(rows) == 46 and len(union) == 45
    edge = {}
    for x, steps in by_center.items():
        for p, q in permutations(steps, 2):
            assert (p, q) not in edge
            edge[p, q] = x
    sizes, fibers = check(set(edge))
    print("transiciones", len(edge), "entradas", sizes,
          "diferencias", len(fibers), "multiplicidad", max(fibers.values()))
    ends = Counter()
    groups = defaultdict(set)
    for (p, q), x in edge.items():
        y, z = x - p, x + q
        assert y in union and z in union and z-y == p+q
        assert p not in groups[p+q]
        groups[p+q].add(p)
        ends[y, z] += 1
    assert sum(map(len, groups.values())) == len(edge)
    print("grupos j=t=1", len(groups), "máximo", max(map(len, groups.values())),
          "extremos", len(ends), "máxima repetición", max(ends.values()))


if __name__ == "__main__":
    squares()
    transitions()
