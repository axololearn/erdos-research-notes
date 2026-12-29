"""Exact checks for Erdős 195. No third-party dependencies."""
from itertools import combinations, permutations
from graphlib import TopologicalSorter, CycleError


def positions(word):
    t = {x: i for i, x in enumerate(word)}
    if len(t) != len(word):
        raise ValueError("repeated value")
    return t


def internal(word):
    """Ordered 4-APs in the displayed terms, for either sign of the step."""
    t = positions(word)
    for a, b in combinations(word, 2):
        c, d = 2 * b - a, 3 * b - 2 * a
        if t[b] < t.get(c, -1) < t.get(d, -1):
            yield a, b, c, d


def brute(word):
    for a, b, c, d in combinations(word, 4):
        if b-a == c-b == d-c:
            yield a, b, c, d


def constraints(word):
    """Necessary conditions on *any* future completion to Z.

    For each ordered pair a,b, c=2b-a and d=3b-2a are determined.
    A triple a,b,c already present forbids a later d. If both c,d are
    missing, then d must precede c. Edges are kept with witnesses.
    """
    t = positions(word)
    edges, failures = {}, []
    for a, b in combinations(word, 2):
        c, d = 2 * b - a, 3 * b - 2 * a
        if c in t:
            if t[c] > t[b] and t.get(d, len(t)) > t[c]:
                failures.append((a, b, c, d))
        elif d not in t:
            edges[d, c] = a, b
    return failures, edges


def obstruction(word):
    failures, edges = constraints(word)
    if failures:
        return 'progression' if failures[0][-1] in word else 'missing', failures[0]
    dag = TopologicalSorter()
    for x, y in edges:
        dag.add(y, x)
    try:
        list(dag.static_order())
    except CycleError as error:
        cyc = error.args[1]
        return 'cycle', [(*edges[x, y], y, x) for x, y in zip(cyc, cyc[1:])]
    return None


def unfold(mags, first=1):
    """Adjacent opposite odd numbers, converted to ordinary integers."""
    return [(s*p-1)//2 for p in mags for s in (first, -first)]


def fold_constraints(mags):
    """Necessary conditions for an order of adjacent pairs {p,-p}.

    Edges x->y mean that the future pair of magnitude x must precede y.
    An edge from a vertex to itself is fatal, by reflecting the progression.
    """
    word = unfold(mags)
    failures, edges = constraints(word)
    if failures:
        return failures[0], {}
    mapped = {}
    for (d, c), (a, b) in edges.items():
        u, v = abs(2*d+1), abs(2*c+1)
        mapped[u, v] = tuple(2*x+1 for x in (a,b,c,d))
    return None, mapped


def test():
    count = 0
    for word in permutations(range(-3, 4)):
        assert set(internal(word)) == set(brute(word))
        for size in (3, 5, 7):
            w = word[:size]
            fails, edges = constraints(w)
            if not fails:
                occurs = bool(list(brute(word)))
                if not occurs:
                    assert all(word.index(x) < word.index(y)
                               for x, y in edges if x in word and y in word)
        count += 1
    assert obstruction([0,1,2]) == ('missing', (0,1,2,3))
    assert obstruction([2,1,0,-1])[0] == 'progression'
    print(f"Verified against brute force for all {count} permutations of [-3,3].")


if __name__ == '__main__':
    test()
    for mags in ([1,3],[1,5,3],[1,9,5,13,3,11,7,15]):
        word = unfold(mags)
        print(mags, 'internal', next(internal(word),None), 'obstruction',obstruction(word))
