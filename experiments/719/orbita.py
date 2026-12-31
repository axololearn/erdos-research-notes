"""All conditional patterns on r+2 points through rank six.
Run with python3 -O experiments/719/orbita.py. No third party packages.
"""
from itertools import combinations


def require(test):
    if not test:
        raise RuntimeError("conditional count failed")


def verify(n, m):
    active = (1 << m) - 1
    pairs = [(1 << a) | (1 << b)
             for a, b in combinations(range(n), 2) if a < m]
    hist = {}
    for cover in combinations(pairs, (m+1)//2):
        seen = 0
        twice = 0
        for pair in cover:
            twice |= seen & pair
            seen |= pair
        if seen & active != active:
            continue
        alone = active & ~twice
        owners = [face & alone for face in cover]
        require(all(owners))
        singles = [one for one in owners if one & (one-1) == 0]
        d = len(owners)-len(singles)
        e = len(singles)*(len(singles)-1)//2
        hist[frozenset(cover)] = (d, e, singles)
    require(hist)
    # Enumerate connected components using only admissible interior changes.
    total = len(hist)
    comps = 0
    left = set(hist)
    while left:
        todo = [left.pop()]
        comps += 1
        D = E = cnt = 0
        while todo:
            chosen = todo.pop()
            d, e, singles = hist[chosen]
            D += d
            E += e
            cnt += 1
            for one in singles:
                edge = next(p for p in chosen if p & one)
                for p in pairs:
                    if p & one:
                        other = (chosen-{edge}) | {p}
                        require(other in hist)
                        if other in left:
                            left.remove(other)
                            todo.append(other)
        if m % 2 == 0:
            require(D == (m//2)*cnt and E == 0)
        elif m == 1:
            require(D == E == 0)
        else:
            require(D == (n-3-(m-3)//2)*E)
    return total, comps


for r in range(2, 7):
    stats = [verify(r+2, m) for m in range(r+3)]
    print(r, sum(t for t, c in stats), sum(c for t, c in stats))
