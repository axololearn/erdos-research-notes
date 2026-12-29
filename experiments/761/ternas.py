"""Finite checks of the lower construction of notes/761/tuplas.md, r=3."""

from itertools import combinations


def antichains(space, start=0, prefix=()):
    yield prefix
    for a in range(start, space):
        # At this point every earlier b is numerically smaller than a.
        if all(a & b != b for b in prefix):
            yield from antichains(space, a + 1, prefix + (a,))


def alphabet(q):
    n = 1 << q
    ideals = []
    for ant in antichains(n):
        down = frozenset(x for x in range(n) if any(x & a == x for a in ant))
        slots = [(a, c) for a in ant for c in range(q) if a >> c & 1]
        ideals.append((down, slots))
    ideals.sort(key=lambda p: -len(p[0]))
    return ideals


def probe(q):
    ideals = alphabet(q)
    letters = [(down, tag) for down, slots in ideals for tag in slots + [None]]
    L = len(letters)
    if q > 3:
        return len(ideals), L, "weights only"
    pair = {}
    for i, j in combinations(range(L), 2):
        a, slot = letters[i]
        b = letters[j][0]
        pair[i, j] = slot[0] if a == b else min(a - b)
        assert pair[i, j] in a
    incoming = {}
    colors = []
    for i, j, k in combinations(range(L), 3):
        left, right = pair[i, j], pair[j, k]
        free = left & ~right
        if free:
            c = (free & -free).bit_length() - 1
        else:
            assert left == right
            c = letters[i][1][1]
        assert 0 <= c < q
        colors.append((i, j, k, c))
        key = j, k, c
        incoming[key] = incoming.get(key, 0) + 1
    # Reconstruct every monochromatic indegree without using the slots.
    for i, j, k, c in colors:
        assert incoming.get((i, j, c), 0) <= 1
    return len(ideals), L, len(colors)


if __name__ == "__main__":
    print("q M2 L triples")
    for q in range(1, 6):
        print(q, *probe(q))
