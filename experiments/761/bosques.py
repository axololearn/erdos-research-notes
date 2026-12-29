"""Small checks for notes/761/{bosques,orientaciones}.md, p=1/2.

Acyclic orientations and spanning forests are counted independently.
Survival messages use floats and stopping tolerance, not a certificate.
"""

from functools import lru_cache
from itertools import combinations


def graph_checks(n, edges):
    m = len(edges)
    assert len(set(map(frozenset, edges))) == m
    assert all(0 <= i < n and 0 <= j < n and i != j for i, j in edges)
    adj = [[] for _ in range(n)]
    for i, j in edges:
        adj[i].append(j)
        adj[j].append(i)

    # Every nonempty acyclic orientation has a nonempty set of sources.
    # Requiring an independent set of sources leaves all other edges free.
    @lru_cache(None)
    def count(mask):
        if not mask:
            return 1
        t, part = 0, mask
        while part:
            if all((part >> i) & (part >> j) & 1 == 0 for i, j in edges):
                t -= (-1) ** part.bit_count() * count(mask ^ part)
            part = (part - 1) & mask
        return t

    acyclic = count(2**n - 1)
    forest = total_z = 0
    for chosen in range(2**m):
        comp = list(range(n))
        z = 0
        for t, (i, j) in enumerate(edges):
            if chosen >> t & 1:
                a, b = comp[i], comp[j]
                if a == b:
                    z += 1
                else:
                    comp = [a if x == b else x for x in comp]
        forest += z == 0
        total_z += z
    assert acyclic <= forest
    mu = total_z / 2**m
    messages = {(i, j): 1.0 for i in range(n) for j in adj[i]}
    for steps in range(20000):
        new = {}
        for i, j in messages:
            failure = 1.0
            for k in adj[i]:
                if k != j:
                    failure *= 1 - messages[k, i] / 2
            new[i, j] = 1 - failure
        change = max((messages[a] - new[a] for a in messages), default=0)
        messages = new
        if change < 1e-13:
            break
    lower = 0.0
    for i in range(n):
        law = [1.0]
        for j in adj[i]:
            p = messages[j, i] / 2
            law = [(1 - p) * x + p * y for x, y in zip(law + [0], [0] + law)]
        lower += sum(max(0, k - 2) * prob for k, prob in enumerate(law)) / 2
    assert lower <= mu + 1e-8
    print(n, m, acyclic, forest, f"{mu:.7f}", f"{lower:.7f}", steps + 1)


if __name__ == "__main__":
    print("n m acyclic forests E[Z] half_sum_B iterations")
    k4 = list(combinations(range(4), 2))
    k5 = list(combinations(range(5), 2))
    graph_checks(4, k4)
    graph_checks(5, k5)
    graph_checks(6, [(i, (i + 1) % 5) for i in range(5)] + [(i, 5) for i in range(5)])
    graph_checks(7, k5[1:] + [(0, 5), (5, 1), (5, 6)])
    graph_checks(8, k4 + [(i + 4, j + 4) for i, j in k4])
    graph_checks(8, [(i, j) for i in range(3) for j in range(3, 8)])
