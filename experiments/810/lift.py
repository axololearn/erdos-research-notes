"""Expand signed Latin blocks and inspect every rectangle of each witness."""
from collections import Counter
from itertools import combinations
from pathlib import Path


def require(ok, message):
    if not ok:
        raise ValueError(message)


def read_witness(path, d):
    lines = [s.strip() for s in path.read_text(encoding="ascii").splitlines()]
    require(lines and lines[0] == f"witness {d}", f"{path}: wrong header")
    require(len(lines) > 2*d and lines[2*d] == "end", f"{path}: missing end")
    # Search statistics after 'end' are not part of the certificate.
    signs = lines[1:d+1]
    for i, row in enumerate(signs):
        require(len(row) == d and set(row) <= {"+", "-"}, f"bad signs row {i}")
    permutations = [list(range(d))]
    for k, row in enumerate(lines[d+1:2*d], 1):
        p = list(map(int, row.split()))
        require(sorted(p) == list(range(d)), f"bad permutation {k}")
        permutations.append(p)
    return signs, permutations


def expand(signs, permutations):
    d = len(signs)
    matrix = [[None] * (2*d) for _ in range(2*d)]
    for i in range(d):
        columns = [p[i] for p in permutations]
        require(sorted(columns) == list(range(d)), f"block row {i} repeats a column")
        for color, j in enumerate(columns):
            a, b = (2*j, 2*j+1) if signs[i][j] == "+" else (2*j+1, 2*j)
            matrix[2*i][a] = matrix[2*i+1][b] = color
    return matrix


def inspect(matrix, d):
    n = 2*d
    require(len(matrix) == n and all(len(row) == n for row in matrix), "wrong shape")
    for axis, lines in (("row", matrix), ("column", zip(*matrix))):
        for i, line in enumerate(lines):
            palette = sorted(x for x in line if x is not None)
            require(palette == list(range(d)), f"bad {axis} {i}")
    total = full = 0
    common = Counter()
    for i, j in combinations(range(n), 2):
        a, b = matrix[i], matrix[j]
        common[sum(u is not None and v is not None for u, v in zip(a, b))] += 1
        for y, z in combinations(range(n), 2):
            total += 1
            cells = (a[y], b[y], a[z], b[z])
            if None not in cells:
                full += 1
                require(len(set(cells)) == 4, f"bad rectangle {i,j,y,z}: {cells}")
    return total, full, sorted(common.items())


def relative_types(permutations):
    """Only diagnostic, not used for verification of any rectangle."""
    counts = Counter()
    for first, second in combinations(permutations, 2):
        left = set(range(len(first)))
        lengths = []
        while left:
            i = min(left)
            length = 0
            while i in left:
                left.remove(i)
                length += 1
                i = first.index(second[i])
            lengths.append(length)
        counts[tuple(sorted(lengths))] += 1
    return sorted(counts.items())


if __name__ == "__main__":
    for degree in (12, 16):
        path = Path(__file__).with_name(f"signed{degree}.txt")
        signs, perms = read_witness(path, degree)
        graph = expand(signs, perms)
        total, full, histogram = inspect(graph, degree)
        print(f"d={degree} side={len(graph)} edges={len(graph)*degree}")
        print(f"rectangles={total} full={full} common={histogram}")
        print(f"relative cycle types={relative_types(perms)}")
