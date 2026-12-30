"""Finite cross-check of the component filter in detector §§3--5."""
from itertools import combinations
from collections import Counter


def matchings(edges, k):
    for r in range(k + 1):
        for M in combinations(edges, r):
            if len({x for e in M for x in e}) == 2*r:
                yield frozenset(M)


def exponent(edges, mark=None):
    blocks = []
    for e in edges:
        s = set(e)
        for block in blocks[:]:
            if s & block:
                blocks.remove(block)
                s |= block
        blocks.append(s)
    if mark is not None and not any(mark in b for b in blocks):
        blocks.append({mark})
    return 2*len(blocks) - sum(map(len, blocks)) - int(mark is not None)


def check(n, gaps, k):
    edges = [(a, a+h) for a in range(n) for h in gaps if a+h < n]
    choices = list(matchings(edges, k))
    counts = Counter()
    for M in choices:
        for N in choices:
            U = M | N
            isolated = {x for x in range(n)} - {v for e in U for v in e}
            for mark in [None, *range(n)]:
                t = exponent(U, mark)
                assert t <= 0
                if t == 0 and not any(v != mark and sum(v in f for f in (*M, *N)) == 1
                                      for v in range(n)):
                    assert M == N
                    assert mark is None or mark in isolated
                    counts['mass' if mark is None else 'prime'] += 1
            for e in edges:
                if any(set(e) & set(f) for f in N):
                    continue
                t = exponent(U | {e})
                assert t <= 0
                # A non-marked vertex occurring just once kills the main term.
                singles = {v for v in range(n) if v not in e and
                           sum(v in f for f in (*M, *N)) == 1}
                if t == 0 and not singles:
                    assert M == N or M == N | {e}
                    counts['triple' if e in M else 'double'] += 1
    print(n, gaps, k, len(choices), counts)


if __name__ == '__main__':
    check(10, (2, 4), 2)
