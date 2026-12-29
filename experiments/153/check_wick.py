"""Exhaust all labelled Wick pairings in the proof of caos.md."""
from collections import Counter
from itertools import combinations, permutations, product

if not __debug__:
    raise RuntimeError("Assertions must be enabled")


def components(vertices, edges):
    reached = {vertices[0]}
    while True:
        new = set(reached)
        for i, j in edges:
            if i in reached or j in reached:
                new.update([i, j])
        if new == reached:
            return new
        reached = new


def trees(vertices, edges):
    for first in combinations(range(len(edges)), len(vertices)-1):
        first = set(first)
        A = [e for i, e in enumerate(edges) if i in first]
        B = [e for i, e in enumerate(edges) if i not in first]
        if len(components(vertices, A)) == len(vertices) == len(components(vertices, B)):
            return A, B
    return None


all_vertices = list(range(4))
connected, disconnected, degrees = Counter(), Counter(), Counter()
one = Counter()
for bits in product((0, 1), repeat=4):
    cubics = [i for i in all_vertices if bits[i]]
    k = len(cubics)
    plus = [i for i in all_vertices for _ in range(bits[i]+int(i<2))]
    minus = [i for i in all_vertices for _ in range(bits[i]+int(i>=2))]
    # Permutations of *labels*: repeated tuples correspond to distinct pairings.
    for perm in permutations(minus):
        edges = list(zip(plus, perm))
        if any(i == j for i, j in edges):
            continue
        C = components(all_vertices, edges)
        if len(C) < 4:
            assert C in ({0, 2}, {0, 3})
            disconnected[k] += 1
            continue
        connected[k] += 1
        assert k >= 1
        if k == 1:
            one[cubics[0]] += 1
            continue
        internal = [(i, j) for i, j in edges if bits[i] and bits[j]]
        assert len(internal) == 2*k-2 and trees(cubics, internal)
        mult = Counter(tuple(sorted(e)) for e in internal)
        degrees[k,tuple(sorted(mult.values()))] += 1

assert sorted(one.values()) == [2]*4
print("connected", sorted(connected.items()))
print("disconnected", sorted(disconnected.items()))
print("internal multiplicities", sorted(degrees.items()))
print("one cubic", sorted(one.items()))
