"""Checks the weighted-list algorithm and separates two criticality hypotheses."""
from collections import Counter
from itertools import combinations
from fractions import Fraction


def pairs(V, q):
    for i in range(q+1):
        yield from map(frozenset, combinations(V, i))


def cut(S, rows):
    return all(S & row for row in rows)


def check(critical, q):
    """Assume the same critical witness is available at each step, with no filters."""
    k = max(map(len, critical))
    t = len(critical)
    points = sorted(set().union(*critical))
    candidates = list(pairs(points, q))
    assert not any(cut(S, critical) for S in candidates)
    for i in range(t):
        other = critical[:i]+critical[i+1:]
        assert any(cut(S, other) for S in candidates)

    def weight(S):
        return (2*k)**(q-len(S))

    history = []
    choices = Counter({frozenset(): 1})
    total = (2*k)**q
    while choices:
        losses = [sum(c*weight(S) for S, c in choices.items() if not S & a)
                  for a in critical]
        assert max(losses)*t >= total
        row = critical[losses.index(max(losses))]
        history.append(row)
        updated = Counter()
        for S, c in choices.items():
            if row & S:
                updated[S] += c
            elif len(S) < q:
                for x in row:
                    updated[S | {x}] += c
        after = sum(c*weight(S) for S, c in updated.items())
        assert Fraction(after, total) <= 1-Fraction(1, 2*t)
        choices, total = updated, after
        for S in candidates:
            assert cut(S, history) == any(T <= S for T in choices)
    assert set(history) == set(critical)
    return len(history)


def example(n):
    """All triples on five points together with the complements of the singletons."""
    V = frozenset(range(n))
    core = list(map(frozenset, combinations(range(5), 3)))
    complements = [V-{i} for i in V]
    assert not set.intersection(set(V), *complements)
    for i in V:
        assert cut({i}, complements[:i]+complements[i+1:])
    for row in core:
        hit = set(range(5))-row
        assert len(hit) == 2 and not hit & row
        assert cut(hit, complements+[a for a in core if a != row])
    assert check(core, 2) == 10
    return n, len(core)


def main():
    if not __debug__:
        raise SystemExit("Use assertions")
    for n in (5, 6, 10, 100):
        print("Helly at least, largest critical size for two", example(n))
    for m, q in ((3,1),(5,2),(5,3),(6,3),(7,3),(6,4)):
        family = list(map(frozenset, combinations(range(m), m-q)))
        print("m,q,steps", m, q, check(family,q))


if __name__ == "__main__":
    main()
