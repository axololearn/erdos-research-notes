"""Alternate exact audit for the lower bound 30.5841 in Erdős 153.

Only the witness test_values.txt is read. No imports from the main checker.
Short-path closure checks the local inequalities. First moments of v give a
second primitive, evaluated from scratch at cumulative mesh boundaries.
"""
from bisect import bisect_left
from collections import Counter
from fractions import Fraction
from itertools import product
from pathlib import Path

D = 10**16
TARGET = Fraction(305841, 10000)
DIFFERENCE = [(-6, 0), (4, 2), (36, 10), (41, 12), (83, 33),
              (88, 36), (120, 60), (130, 68)]
W = [40, 26, 8, -4, -6, -2]


def tangent(k):
    assert k >= 4
    if k <= 6:
        return [(47, 104), (51, 124), (63, 196)][k - 4]
    return 10*k + 5, 5*k*(k+1)


def local_cycles():
    # The newest bit is the first coordinate of the tuple.
    states = list(product((0, 1), repeat=6))
    for gaps in (False, True):
        nodes = [s for s in states if not gaps or s[0]]
        coefficients = [tangent(k) for k in range(4, 8)] if gaps else DIFFERENCE
        for a, b in coefficients:
            costs = [[None for _ in nodes] for _ in nodes]
            if gaps:
                assert a <= 75  # beyond g=24, both state and interaction are fixed
            for i, state in enumerate(nodes):
                for z in (range(1, 25) if gaps else range(2)):
                    if gaps:
                        past = ((0,)*(z-1) + state)[:6]
                        end = (1,) + past[:5]
                        value = 5*z*z-a*z+b-sum(x*y for x, y in zip(past, W))
                    else:
                        end = (z,) + state[:5]
                        value = b+z*(sum(x*y for x, y in zip(state, W))-a)
                    j = nodes.index(end)
                    if costs[i][j] is None or value < costs[i][j]:
                        costs[i][j] = value
            # Floyd-Warshall with no empty paths in the initial diagonal.
            for j in range(len(nodes)):
                for i in range(len(nodes)):
                    if costs[i][j] is None:
                        continue
                    for k, second in enumerate(costs[j]):
                        if second is None:
                            continue
                        v = costs[i][j]+second
                        if costs[i][k] is None or v < costs[i][k]:
                            costs[i][k] = v
            assert all(costs[i][i] is None or costs[i][i] >= 0
                       for i in range(len(nodes)))
    # Pointwise estimate for all later k, worst at k=7 for g in 1,...,6.
    for g in range(1, 7):
        assert sum(max(0, t) for t in W[g-1:]) <= 5*(g-7)*(g-8)
    print('No negative cycle in any of the twelve systems.')


def steps():
    # Start with the two outermost tangents. Add the change in mass on
    # the whole support of each increment. Merge coincident jump radii.
    k = 4
    mass = 8*tangent(k)[0]*D
    jump = Counter()
    previous = D
    while k < 10**6:
        j = k + max(1, k//80)
        if k < 10:
            r = [4382, 3225, 2422, 1864, 1477, 1197][k-4]*10**12
        else:
            r = D*4000**2//(579*(k+j+1))**2
        assert 0 < r < previous
        a, b = tangent(k)
        aa, bb = tangent(j)
        mass += 8*r*(aa-a)
        jump[r] += 2*(bb-b)
        previous = r
        k = j
    assert k == 1004696
    radii = [8803, 8136, 5618, 3959, 2480, 940, 600]
    for m, x in enumerate(radii):
        c, d = DIFFERENCE[m]
        cc, dd = DIFFERENCE[m+1]
        r = x*10**12
        mass -= 2*r*(dd-d)
        jump[D-r] += cc-c
    assert mass == 5290024888916228480
    assert len(jump) == 885 and min(jump.values()) > 0
    return Fraction(mass, D), jump


def check():
    mass, jump = steps()
    v = list(map(int, Path(__file__).with_name('test_values.txt').read_text().split()))
    mesh = [0]
    while mesh[-1] < D//2:
        mesh.append(min(D//2, mesh[-1]+max(1, mesh[-1]//300)))
    assert len(mesh) == len(v)+1 == 9622 and min(v) > 0
    full = mesh + [D-t for t in reversed(mesh[:-1])]
    values = v + v[::-1]
    F, G = [0], [0]
    for a, b, w in zip(full, full[1:], values):
        assert a < b
        F.append(F[-1]+w*(b-a))
        G.append(G[-1]+w*(b*b-a*a))

    def evaluate(z):
        # F(z) = integral v, G(z) = integral 2tv in integer coordinates.
        if z <= 0:
            return 0, 0
        assert z <= D
        i = bisect_left(full, z)-1
        f = F[i]+values[i]*(z-full[i])
        g = G[i]+values[i]*(z*z-full[i]**2)
        return f, 2*z*f-g

    terms = [(r, w, *evaluate(r)) for r, w in jump.items()]
    base = 1000*(10*TARGET+2*tangent(4)[1]-DIFFERENCE[-1][0])
    assert base == 383841
    ratio = loss = Fraction(0)
    previous_integral = previous_osc = 0
    for i, (l, u, weight) in enumerate(zip(mesh, mesh[1:], v)):
        # Evaluate the cumulative expressions at the right endpoint.
        integral = 2*u*base.numerator*F[-1]
        osc = 0
        for r, m, f, g in terms:
            a, b = evaluate(r-u)
            c, d = evaluate(r+u-D)
            integral += 1000*m*(g-b+d)
            osc += 1000*m*(f-a+c)
        h = u-l
        U, O = integral-previous_integral, osc-previous_osc
        assert U > 0 and O >= 0
        rho = Fraction(U, 2*h*weight*D*1000)
        eps = Fraction(h*O, 2*previous_integral) if i else Fraction(2*h*O, U)
        if rho > ratio:
            ratio, ratio_cell = rho, i
        if eps > loss:
            loss, loss_cell = eps, i
        previous_integral, previous_osc = integral, osc
    assert ratio < Fraction(5290016, 10000)
    assert 0 < loss < Fraction(1, 700000)
    assert (1+Fraction(1, 700000))*Fraction(5290016, 10000) < mass
    assert ratio*(1+loss) < mass
    print('Maximum cell ratio, zero-based cell', ratio_cell, ratio)
    print('Maximum primitive error, zero-based cell', loss_cell, loss)
    print('Exact positive margin', mass-ratio*(1+loss))
    print('Verified lower bound', TARGET)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    local_cycles()
    check()
