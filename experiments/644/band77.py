"""Exact finite part of the proof for P8. Requires Python 3.10+ and z3-solver.
Run directly. Data give proposed sufficient tests only. All are checked here.
"""
from fractions import Fraction as Q
from itertools import combinations, product, chain
from math import gcd
from pathlib import Path
import json
import z3 as Z

T = Q(77, 100)
# In thousandths: the closed band to eliminate, then the open band already known.
STAGES = [(250, 390, 0, 0), (390, 450, 250, 390), (190, 250, 250, 450), (450, 540, 250, 450),
          (150, 190, 190, 540), (540, 595, 150, 540)]
# x>=y>=z>=0, x+y<=1.  Each row means a*x+b*y+c*z+e<=0.
BASE = [(-1, 1, 0, 0), (0, -1, 1, 0), (0, 0, -1, 0), (1, 1, 0, -1)]


def check(ok, message):
    if not ok:
        raise ValueError(message)


def dot(v, w):
    return sum(a*b for a, b in zip(v, w, strict=True))


def classes(p):
    check(len(p) == 3 and all(p), 'bad mask family')
    check(all(type(m) is int and 0 < m < 32 for m in chain(*p)), 'bad mask')
    check(all(a & b for s, t in combinations(p, 2) for a in s for b in t),
          'disjoint masks on two pair classes')
    all_masks = range(1, 32)
    q = [[m for m in all_masks if all(m & b for b in s)] for s in p]
    return [sorted({m for m in s if not any(b != m and b & m == b for b in s)})
            for s in p + q]


def mass(x, y, z):
    return [x, y, z, 1-y-z, 1-x-z, 1-x-y]


def det3(a, b, c):
    return (a[0]*(b[1]*c[2]-b[2]*c[1]) - a[1]*(b[0]*c[2]-b[2]*c[0])
            + a[2]*(b[0]*c[1]-b[1]*c[0]))


def null_vector(rows):
    # Signed maximal minors of a 3 by 4 matrix.
    w = [(-1)**i * det3(*(v[:i]+v[i+1:] for v in rows)) for i in range(4)]
    d = gcd(*w)
    if d:
        if next(j for j in w if j) < 0:
            d = -d
        return tuple(j//d for j in w)


def vertices(cuts):
    faces = BASE + cuts
    for v in faces:
        check(len(v) == 4 and all(type(i) is int for i in v), 'bad cut')
    points = set()
    for rows in combinations(faces, 3):
        w = null_vector(rows)
        if w and w[3] > 0 and all(dot(w, r) <= 0 for r in faces):
            points.add(w)
    check(points, 'empty proposed static cell')
    return points


def static(p, cuts):
    """Check an actual fractional assignment at each vertex by exact linear LP."""
    choices = classes(p)
    S = Z.SolverFor('QF_LRA')
    values = [{m: Z.Real(f'v{j}_{m}') for m in s} for j, s in enumerate(choices)]
    S.add(*[v >= 0 for row in values for v in row.values()])
    for i in range(5):
        S.add(sum(v for row in values for m, v in row.items() if m >> i & 1) <= T)
    vs = vertices(cuts)
    for a, b, c, den in vs:
        S.push()
        for row, size in zip(values, mass(Q(a, den), Q(b, den), Q(c, den)), strict=True):
            S.add(sum(row.values()) == size)
        check(S.check() == Z.sat, ('invalid static cell', p, a, b, c, den))
        S.pop()
    return len(vs)


def weights():
    """Rays for four nonnegative prices, subdivided by equal subset sums."""
    walls = [v for v in product((-1, 0, 1), repeat=4) if v > (0, 0, 0, 0)]
    rays = set()
    for rows in combinations(walls, 3):
        w = null_vector(rows)
        if w and min(w) >= 0:
            rays.add(w)
    return sorted(rays)


def response(solver, stage, j, A, B, sizes):
    r = [Z.Real(f'r{j}_{i}') for i in range(6)]
    solver.add(sum(r) <= 1)
    for a, b in zip(r, sizes, strict=True):
        solver.add(a >= 0, a <= b)
    for i in range(3):
        h = sum(r[:3])-r[i]+r[i+3]
        solver.add(Z.Or(h <= A, h >= B))
    if stage == 5:
        check(j == 3, 'expected cap 245/1000')
        cap = Q(245, 1000)
        solver.add(r[1] == 0, r[2] == 0, r[0] <= cap, r[3] <= 1+sizes[0]-cap-T)
    else:
        check(j in (0, 1, 2), 'unexpected priority')
        prefix = 0
        for i in [(1, 2, 0, 3), (0, 2, 1, 4), (0, 1, 2, 5)][j]:
            prefix += sizes[i]
            solver.add(Z.Or(r[i] == 0, r[i] <= prefix-T))
    return r


def fails(p, sizes, r, rays):
    """Some occupied subclass lacks a mask or some nonnegative price separates."""
    choices = classes(p)
    choices += [[m for m in s if not m & 1] for s in choices]
    amounts = [a-b for a, b in zip(sizes, r, strict=True)] + r
    failures = [a > 0 for a, s in zip(amounts, choices, strict=True) if not s]
    rows = set()
    for w in rays:
        cost = [sum(v for i, v in enumerate(w, 1) if m >> i & 1) for m in range(32)]
        row = [sum(w)] + [min((cost[m] for m in s), default=0) for s in choices]
        g = gcd(*row)
        rows.add(tuple(v//g for v in row))
    failures += [dot(row[1:], amounts) > T*row[0] for row in sorted(rows)]
    return Z.Or(*failures)


def eliminate(stage, cells, tests, rays):
    low, high, A, B = (Q(i, 1000) for i in STAGES[stage])
    solver = Z.SolverFor('QF_LRA')
    x, y, z, d, u, v = Z.Reals('x y z d u v')
    p = [x, y, z]
    sizes = mass(*p)
    solver.add(x >= y, y >= z, z >= 0, x+y <= 1)
    solver.add(Z.Or(Z.And(d == x, u == y, v == z),
                    Z.And(d == y, u == x, v == z),
                    Z.And(d == z, u == x, v == y)))
    solver.add(d >= low, d <= high)
    if stage == 1:
        solver.add(u <= 2-T-d-B, v <= B)
    else:
        solver.add(2*u <= 2-T-d)
    for w in p:
        solver.add(Z.Or(w <= A, w >= B))
    for _, cuts in cells:
        solver.add(Z.Or(*[dot(row, [x, y, z, 1]) > 0 for row in cuts]))
    answers = {j: response(solver, stage, j, A, B, sizes) for j in sorted({j for j, _ in tests})}
    for j, masks in tests:
        solver.add(fails(masks, sizes, answers[j], rays))
    status = solver.check()
    check(status == Z.unsat, ('uncovered or undecided', stage, status))
    print(f'[{low},{high}] using ({A},{B}): {len(tests)} adaptive tests, {status}')


def main():
    data = json.loads(Path(__file__).with_name('band77_masks.json').read_text())
    cells, tests = data['static'], data['adaptive']
    count = sum(static(p, cuts) for p, cuts in cells)
    rays = weights()
    print(f'{len(cells)} static cells, {count} vertices counted with multiplicities, {len(rays)} price rays')
    check(len(tests) == len(STAGES), 'missing stages')
    for stage, batch in enumerate(tests):
        eliminate(stage, cells, batch, rays)


if __name__ == '__main__':
    main()
