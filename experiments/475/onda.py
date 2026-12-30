"""Two signed walks in [0,d]. The second ends two units beyond the first."""
from itertools import accumulate, combinations, product

# For a block, index j indicates a jump of magnitude d-j, signs alternating.
BLOCK = {
    'A': ((3, 8, 9, 6, 2, 1, 7, 10, 5, 4), (13, 18, 15, 16, 17, 14, 11, 12)),
    'B': ((2, 4, 5, 6, 3, 1, 7, 12, 11, 10, 9, 8), (13, 18, 19, 20, 17, 14, 15, 16)),
    'C': ((2, 8, 11, 12, 7, 1, 5, 6, 3, 4, 9, 10), (13, 14, 15, 20, 17, 18, 19, 16)),
}
TAIL = {
    18: ('A', (5, 3, -2, 1, -4, 7, -6)),
    19: ('A', (8, -5, 6, -3, -1, 2, 4, -7)),
    20: ('B', (7, -2, 1, 3, -6, 5, -4)),
    21: ('B', (8, -3, 2, -1, 4, -7, 6, -5)),
    22: ('A', (11, -8, 7, -2, 1, -4, 9, -10, 3, 5, -6)),
    23: ('C', (6, 4, -9, 10, -7, 8, -5, 2, -1, -3)),
    24: ('B', (11, -6, 7, -8, 9, -10, 5, 1, -2, 3, -4)),
    25: ('B', (12, -7, 8, -9, 10, -11, 6, -1, 2, -3, 4, -5)),
}
SMALL = {
    5: (3, 2, -4, 1),
    6: (4, -2, 3, 1, -5),
    7: (5, -3, 2, -1, 4, -6),
    8: (6, -2, 3, -4, 5, -7, 1),
    9: (7, -1, 2, -5, 6, -8, 4, -3),
    10: (8, -6, 7, 1, -9, 5, -2, 3, -4),
    11: (8, 2, -5, 4, -7, 9, -10, 6, -3, -1),
    12: (10, -8, 9, -6, 7, -11, 5, 3, -2, -4, 1),
    13: (11, -9, 10, -5, 6, -12, 8, -3, 4, -7, 2, -1),
    14: (12, -10, 11, -6, 7, -13, 9, -2, 3, -8, 1, 5, -4),
    15: (13, -11, 12, -7, 8, -14, 10, -5, 4, 2, -9, 6, -1, -3),
    16: (14, -12, 13, -10, 11, -15, 7, 5, -4, -2, 3, 1, -8, 9, -6),
    17: (15, -13, 14, -11, 12, -16, 10, -7, 8, -9, 6, 4, -5, 2, -3, -1),
}


def alt(xs):
    return [(-1)**i * x for i, x in enumerate(xs)]


def core(d):
    assert d >= 5
    v = [d, 1-d] + alt(range(d-3, 0, -1))
    if d == 5:
        v[-1] = 1
    if d < 18:
        return list(SMALL[d]), v
    t, r = divmod(d-18, 8)
    name, tail = TAIL[18+r]
    first, wave = BLOCK[name]
    u = alt(d-i for i in first)
    for j in range(t):
        u.extend(alt(d-8*j-i for i in wave))
    return u + list(tail), v


def simple(xs, d):
    ps = list(accumulate(xs, initial=0))
    assert min(ps) == 0 and max(ps) <= d and len(ps) == len(set(ps))


def construct(m, d, b):
    u, v = core(d)
    x, y = [], []
    above = [j for j in range(m-1, d, -1) if j not in b or -j not in b]
    singles = [j for j in above if j in b or -j in b]
    waiting = None
    for j in above:
        if j not in singles:
            assert waiting is None
        elif waiting is None:
            waiting = j in b
        else:
            assert waiting != (j in b)
            waiting = None
    assert waiting is None and {d, 2-d} <= b and m not in b and -m not in b
    lower = {s for s in b if abs(s) <= d} - {d, 2-d}
    assert not lower or d >= 6
    assert lower <= {-s for s in v}
    k = 0
    for s in v:
        if -s in lower:
            k += 1
        else:
            assert k % 2 == 0
    assert k % 2 == 0
    v = [s for s in v if -s not in lower]
    for s in alt(above):
        if s not in b:
            x.append(s)
        if -s not in b:
            y.append(s)
    if len(x)%2:
        u, v = [-s for s in v], [-s for s in u]
    x += u
    y += v
    simple(x, m-1)
    simple(y, m-1)
    assert sum(x) == sum(y)
    return x + [m] + [-s for s in reversed(y)] + [-m]


def check():
    for d in range(5, 1201):
        u, v = core(d)
        simple(u, d)
        simple(v, d)
        assert sum(v) == sum(u)+2
        assert sorted(u + [-s for s in v]) == sorted(set(range(-d, d+1)) - {0, d, 2-d})
    count = 0
    for m in range(10, 36):
        for d in range(5, m-4):
            for a, b in combinations(range(d+1, m-1), 2):
                if b == a+1:
                    continue
                omissions = {d, 2-d, a, -a-1, b, -b-1}
                steps = construct(m, d, omissions)
                assert sorted(steps) == sorted(set(range(-m, m+1)) - {0} - omissions)
                assert len({s % (2*m+1) for s in accumulate(steps)}) == len(steps)
                count += 1
    print("core d=5..1200, upper pairs", count)
    extra = 0
    for m in range(10, 36):
        for d in range(6, m):
            candidates = [a for a in range(1, m-1) if a>d or (a+1<=d-3 and (a-d)%2 == 0)]
            for a, b in combinations(candidates, 2):
                if a > d or b == a+1:
                    continue
                omissions = {d, 2-d, a, -a-1, b, -b-1}
                steps = construct(m, d, omissions)
                assert sorted(steps) == sorted(set(range(-m, m+1)) - {0} - omissions)
                assert len({s % (2*m+1) for s in accumulate(steps)}) == len(steps)
                extra += 1
    print("at least one lower pair", extra)
    partial = 0
    for d in (5, 6, 18, 19, 20, 21, 22, 23, 24, 25):
        m = d+8
        for spec in product((0, 1, -1, 2), repeat=7):
            # 0 absent, 1 positive, -1 negative, 2 both.
            if 0 not in spec or sum((m-1-j)*s for j, s in enumerate(spec) if abs(s)==1)!=2:
                continue
            kept = [s for s in spec if s != 0]
            valid = True
            j = 0
            while j < len(kept):
                if kept[j] == 2:
                    j += 1
                elif j+1 == len(kept) or kept[j+1] != -kept[j]:
                    valid = False
                    break
                else:
                    j += 2
            if not valid:
                continue
            omissions = {d, 2-d}
            for j, s in enumerate(spec):
                for sign in (1, -1):
                    if s not in (2, sign):
                        omissions.add(sign*(m-1-j))
            steps = construct(m, d, omissions)
            assert sorted(steps) == sorted(set(range(-m, m+1)) - {0} - omissions)
            assert len({s % (2*m+1) for s in accumulate(steps)}) == len(steps)
            partial += 1
    print("fully absent magnitudes", partial)


if __name__ == "__main__":
    assert __debug__
    check()
