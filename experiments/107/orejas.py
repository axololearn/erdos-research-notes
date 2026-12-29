"""Two adjacent ears of a hexagon. See notes/107/oreja.md."""

from itertools import combinations as C, product
import sys

assert sys.argv[1:] in ([], ["--una"])

n, m, d = 28, 5, 2

# Each pair has two monotone lower bounds on the chain lengths.
E = []
V = {}


def x(*t):
    if t not in V:
        V[t] = len(V) + 1
    return V[t]


def row(i, j, u, k):
    return x("r", i, j, u, k)


for i, j in C(range(n), 2):
    for u in [0, 1]:
        E.extend([[row(i, j, u, 1)], [-row(i, j, u, m)]])
        for k in range(2, m):
            E.append([-row(i, j, u, k), row(i, j, u, k - 1)])
    for k in range(1, m + 1):
        E.append([-row(i, j, 0, k), -row(i, j, 1, m + 1 - k)])
for i, j, k in C(range(n), 3):
    for u in [0, 1]:
        for r in range(1, m):
            E.append([(2 * u - 1) * x(i, j, k), -row(j, k, u, r), row(i, j, u, r + 1)])


# The common cup to the left.
def f(i, j, k):
    return x("f", i, j, k)


for i, j in C(range(n), 2):
    E.extend([[f(i, j, 1)], [-f(i, j, m)]])
    for z in range(1, m):
        E.extend(
            [
                [-f(i, j, z + 1), f(i, j, z)],
                [-row(i, j, 0, z), -f(i, j, m + 1 - z)],
                [-row(i, j, 1, z), f(i, j, z)],
            ]
        )
for i, j, k in C(range(n), 3):
    for z in range(2, m):
        o = x(i, j, k)
        a, b, c = f(i, j, z), f(i, k, z), f(j, k, z)
        for t, r, h in C((a, b, c, o), 3):
            E.extend([[t, -r, h], [-t, r, -h]])
for i, j, k in C(range(n), 3):
    for u in [0, 1]:
        o = (2 * u - 1) * x(i, j, k)
        for r in range(2, m):
            E.extend(
                [
                    [o, -row(j, k, u, r), row(i, k, u, r)],
                    [-o, -row(i, k, u, r), row(j, k, u, r)],
                ]
            )

# Sign sequences and paths between fixed endpoints.
for q in C(range(n), 4):
    w = [x(*t) for t in C(q, 3)]
    for a, b, c in C(w, 3):
        E.extend([[a, -b, c], [-a, b, -c]])
for i, j in C(range(n), 2):
    for u in [0, 1]:
        for r in range(1, m):
            t = x("chain", i, j, u, r)
            if j - i < r:
                E.append([-t])
            else:
                E.append([-t, row(i, j, u, 1)])
                for chain in C(range(i + 1, j), r - 1):
                    p = (i, *chain, j)
                    E.append(
                        [t]
                        + [(2 * u - 1) * x(a, b, c) for a, b, c in zip(p, p[1:], p[2:])]
                    )
    for r in range(3, m):
        E.append([-x("chain", i, j, 0, r), -x("chain", i, j, 1, m + 2 - r)])

# All interior points in the second ear as well.
if "--una" not in sys.argv:
    for i in range(n - 1):
        E.append([f(i, n - 1, m - 1)])

for i in range(n - 1):
    E.extend([[x("d", i, 1)], [-x("d", i, d + 1)]])
    for j in range(i + 1, n - 1):
        for t in range(1, d + 1):
            E.append([x(i, j, n - 1), -x("d", i, t), x("d", j, t + 1)])


# Downsets of the triangle of ranks on increasing pairs.
cells = [(u, v) for u in range(1, m - 1) for v in range(1, m - u)]
T = [
    t
    for t in product(*(range(m - k) for k in range(1, m - 1)))
    if all(a >= b for a, b in zip(t, t[1:]))
]


def y(i, j):
    return x(i, j, n - 1)


def h(i, u, v):
    return x("shape", i, u, v)


for i in range(n - 1):
    for u, v in cells:
        if u > 1:
            E.append([-h(i, u, v), h(i, u - 1, v)])
        if v > 1:
            E.append([-h(i, u, v), h(i, u, v - 1)])
    E.append([x("T", i, t) for t in T])
    for t in T:
        z = x("T", i, t)
        for u, v in cells:
            E.append([-z, h(i, u, v) if t[u - 1] >= v else -h(i, u, v)])
for i, j in C(range(n - 1), 2):
    for u, v in cells:
        E.append([-y(i, j), -row(i, j, 0, u + 1), -row(i, j, 1, v), h(i, u, v)])
        E.append([-y(i, j), row(i, j, 0, u + 2), row(i, j, 1, v + 1), -h(j, u, v)])
    for t in T:
        for q in T:
            if all(a <= b for a, b in zip(t, q)):
                E.append([-x("T", i, t), -x("T", j, q), -y(i, j)])

# At most one of the 28 assigned position types is missing.
if d == 2:
    for i in range(n - 1):
        for t in T:
            for s in [0, 1]:
                a = x("d", i, 2) if s else -x("d", i, 2)
                w = x("st", s, t, i)
                E.extend([[-w, a], [-w, x("T", i, t)], [w, -a, -x("T", i, t)]])
    for s in [0, 1]:
        for t in T:
            for i, j in C(range(n - 1), 2):
                E.append([-x("st", s, t, i), -x("st", s, t, j)])
    if n >= 28:
        Z = []
        for s in [0, 1]:
            for t in T:
                z = x("missing", s, t)
                E.append([z] + [x("st", s, t, i) for i in range(n - 1)])
                for w in Z:
                    E.append([-z, -w])
                Z.append(z)

print("p cnf", len(V), len(E))
for t in E:
    print(*t, 0)
