"""Check an explicit perfect B-colouring of degree 6 with 14 vertices per side."""
from itertools import combinations, product
import sys

if not __debug__:
    raise SystemExit("Use Python without -O")

N = 14
DEG = 6
P = (0, 6, 1, 9, 12, 10, 2, 11, 3, 8, 13, 7, 5, 4)
# A generator of order six permutes the six colours transitively.
def translate(i, g):
    return (i + g) % 3 + 3 * ((i // 3 + g // 3) % 2)

def row(i, g):
    if i < 2:
        return i
    start = 2 if i < 8 else 8
    return start + translate(i - start, g)

def col(i, g):
    if i >= 12:
        return 12 + ((i + g // 3) % 2)
    start = 0 if i < 6 else 6
    return start + translate(i - start, g)

def check(p):
    square = [[None] * N for i in range(N)]
    for g in range(DEG):
        for i, j in enumerate(p):
            x, y = row(i, g), col(j, g)
            assert square[x][y] is None
            square[x][y] = g
    for side in (square, zip(*square)):
        for line in side:
            assert sorted(c for c in line if c is not None) == list(range(DEG))
    count = 0
    for rows in combinations(range(N), 2):
        for cols in combinations(range(N), 2):
            colors = [square[i][j] for i, j in product(rows, cols)]
            if None not in colors:
                assert len(set(colors)) == 4
                count += 1
    return count

def search(start=(), cells=frozenset()):
    if len(start) == N:
        check(start)
        return start
    i = len(start)
    for j in range(N):
        if j in start:
            continue
        orbit = {(row(i, g), col(j, g)) for g in range(DEG)}
        if len(orbit) != DEG or orbit & cells:
            continue
        bigger = cells | orbit
        p = start + (j,)
        # Checking the first colour suffices since the orbit union is invariant.
        if any((a, p[b]) in bigger and (b, p[a]) in bigger
               for a, b in combinations(range(len(p)), 2)):
            continue
        candidate = search(p, bigger)
        if candidate:
            return candidate
    return None

if __name__ == "__main__":
    print("Order 14, degree 6, rainbow rectangles:", check(P))
    if "--search" in sys.argv:
        print("Orbit search:", search())
