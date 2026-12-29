"""Exhaust the identities in section 4 on K5, with mu=1/8.

Every state of an edge is free (0), blue (1) or red (2). All potentials
are scaled by 8*2**10. No estimate for growing n is inferred here.
"""
from collections import Counter
from itertools import combinations, permutations

if not __debug__:
    raise ValueError("Run without -O")

n = 5
edges = list(combinations(range(n), 2))
bits = [1 << j for j in range(len(edges))]
digit = [3**j for j in range(len(edges))]
scale = 8 << len(edges)
states = []
for code in range(3**len(edges)):
    blue, red, free = 0, 0, []
    for i, d in enumerate(digit):
        value = code // d % 3
        if value == 1:
            blue |= bits[i]
        elif value == 2:
            red |= bits[i]
        else:
            free.append(i)
    states.append((blue, red, free))


def cliques(k):
    return [sum(1 << edges.index(e) for e in combinations(vertices, 2))
            for vertices in combinations(range(n), k)]


def evaluate(terms, owner, blocked):
    return sum((v << (len(edges) - (mask & ~owner).bit_count()))
               for mask, v in terms.items() if not mask & blocked)


def run(k):
    # P from individual k-cliques with the two separate penalties.
    C = cliques(k)
    terms = Counter({mask: 8 for mask in C})
    for a, b in combinations(C, 2):
        t = (a & b).bit_count()
        if t >= 1:
            terms[a | b] -= 1
        if t >= 2:
            terms[a | b] -= 8
    # R is an example with positive weights. Its sign matters for (6).
    witnesses = {mask: 8 for mask in cliques(k + 1)}
    P = [evaluate(terms, blue, red) for blue, red, _ in states]
    R = [evaluate(witnesses, red, blue) for blue, red, _ in states]
    assert max(P) <= 16 * len(edges) * scale
    count = 0
    lam = 11
    for code, (_, _, free) in enumerate(states):
        # Knock out a variable, or both, then use inclusion-exclusion.
        p, r = P[code], R[code]
        px = {i: p - P[code + 2*digit[i]] for i in free}
        rx = {i: r - R[code + digit[i]] for i in free}
        assert all(px[i] <= 16*scale and rx[i] >= 0 for i in free)
        if len(free) < 2:
            continue
        best = max(px[i] + lam*rx[i] for i in free)
        for i, j in permutations(free, 2):
            D = digit[i] + digit[j]
            pxy = px[i] + px[j] - p + P[code + 2*D]
            rxy = rx[i] + rx[j] - r + R[code + D]
            new = code + digit[i] + 2*digit[j]
            dp, dr = P[new] - p, R[new] - r
            assert pxy <= 2*scale and rxy >= 0
            assert dp == px[i] - px[j] - pxy
            assert dr == -rx[i] + rx[j] - rxy
            if px[i] + lam*rx[i] == best:
                assert dp - lam*dr >= -2*scale
            count += 1
    assert count == len(edges)*(len(edges)-1)*3**(len(edges)-2)
    print("k", k, "states", len(states), "ordered continuations", count)


for size in (3, 4):
    run(size)
