"""Exact finite test of common translations, centering and Gram bounds.
The finite quadratic sets are examples only, with no claim of a uniform cap.
"""
from itertools import combinations_with_replacement
from fractions import Fraction
from math import isqrt


def dot(a, b):
    return sum(x*y for x,y in zip(a,b))


def data(x, m):
    p = 8*x
    b = sorted({a*a//4 for a in range(1, isqrt(5*x)+1) if 4*(a*a//4) >= x})
    f = [0]*p
    for i in b:
        for j in b:
            f[i+j] += 1
    f_cases = [f[-u:]+f[:-u] if u else f for u in range(m)]
    sums = [sum(col) for col in zip(*f_cases)]
    vectors = [[m*a-b for a,b in zip(v,sums)] for v in f_cases]
    g = [[dot(v,w) for w in vectors] for v in vectors]
    g0 = [[dot(v,w) for w in f_cases] for v in f_cases]
    total = sum(map(sum,g0))
    for i in range(m):
        assert sum(g[i]) == 0
        for j in range(m):
            assert g[i][j] == m*m*g0[i][j] - m*sum(g0[i]) - m*sum(g0[j]) + total
    assert sum(dot(v,v) for v in g) <= m**4 * sum(dot(v,v) for v in g0)
    masks = [sum(1<<i for i,t in enumerate(range(x, 2*x)) if not row[t]) for row in f_cases]
    return masks, g, min(sums[x:2*x]), max(f)


def evaluate(x, table, shifts):
    masks, g, cm, peak = table
    misses = (1<<x)-1
    for u in shifts:
        misses &= masks[u]
    n = misses.bit_count()
    total = sum(g[u][v] for u in shifts for v in shifts)
    k = len(shifts)
    diag = max(g[u][u] for u in shifts)
    off = max([0]+[g[u][v] for i,u in enumerate(shifts) for v in shifts[i+1:]])
    assert n*(cm*k)**2 <= total <= k*(diag+k*off)
    return Fraction(n,x)


if __name__ == "__main__":
    scales = [128,256,512,1024,2048]
    m = 17
    tables = {x:data(x,m) for x in scales}
    print("X min_window_sum finite_peak")
    for x in scales:
        print(x, tables[x][2], tables[x][3])
    for k in (1,2,3,4):
        rows = [(tuple(evaluate(x,tables[x],shifts) for x in scales),shifts)
                for shifts in combinations_with_replacement(range(m),k)]
        best = min(rows,key=lambda r:(max(r[0]),sum(r[0]),r[1]))
        print(k, len(rows), best[1], *(str(q) for q in best[0]))
