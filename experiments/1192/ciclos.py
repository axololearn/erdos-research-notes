"""Exact small cases, independent of symbolic geometry. Run with Python 3."""

from collections import Counter
from itertools import permutations, combinations_with_replacement
from math import factorial


def table(r):
    # The sink is r. Relabelling other vertices fixes the first colour.
    perms = list(permutations(range(r)))
    arcs = [c[1:] + (r,) for c in perms]
    nxt = [dict(zip(perm, a)) for perm, a in zip(perms, arcs)]

    def count(colours):
        score = 0
        for assignment in perms:
            parent = [nxt[colours[assignment[j]]][j] for j in range(r)] + [r]
            # Reach the sink in at most r steps if there is no cycle.
            for _ in range(r.bit_length()):
                parent = [parent[j] for j in parent]
            score += min(parent) == r
        return score

    scores = Counter(count((0,) + c) for c in
                     combinations_with_replacement(range(len(perms)), r - 1))
    opposite = count((0,) * (r // 2) + (len(perms)-1,) * (r-r//2))
    assert opposite == factorial(r // 2) * factorial(r - r // 2)
    assert min(scores) >= 2 ** ((r-1) // 2)
    print("r", r, "cases", sum(scores.values()), "min", min(scores),
          "max", max(scores), "minimum count", scores[min(scores)])


if __name__ == "__main__":
    for dim in range(2, 5):
        table(dim)
