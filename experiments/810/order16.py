"""The degree-eight certificate. No external packages."""
from collections import Counter
from itertools import combinations, permutations

if not __debug__:
    raise SystemExit("Run without -O")


def dot(u, v):
    return bin(u & v).count("1") % 2


def valid(values):
    return all(dot(i ^ j, values[i] ^ values[j])
               for i, j in combinations(range(8), 2))


def check():
    v = (0, 1, 3, 6, 7, 4, 5, 2)
    assert valid(v)
    options = [w for w in permutations(range(1, 8)) if valid((0,) + w)]
    assert (0,) + options[0] == v
    rows = [{} for _ in range(16)]
    for x, row in enumerate(rows):
        r, e = divmod(x, 2)
        for c in range(8):
            y = 2*(r ^ c) + (e ^ dot(v[c], r))
            assert y not in row
            row[y] = c
        assert len(row) == 8
    for y in range(16):
        assert sorted(row[y] for row in rows if y in row) == list(range(8))
    intersections = Counter()
    total = full = 0
    for x, u in combinations(range(16), 2):
        intersections[len(rows[x].keys() & rows[u].keys())] += 1
        for y, w in combinations(range(16), 2):
            total += 1
            cells = [rows[i].get(j) for i in (x, u) for j in (y, w)]
            if None not in cells:
                full += 1
                assert len(set(cells)) == 4
    print("maps with zero fixed", len(options))
    print("cells", sum(map(len, rows)), "all rectangles", total, "full", full)
    print("common columns", sorted(intersections.items()))


if __name__ == "__main__":
    check()
