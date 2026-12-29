"""Diagnostic only. Two visits to an isolated 10-cycle, ignoring three or more.
The fee already exceeds the available budget through 170.
"""
from itertools import permutations
from functools import cache
from bandas import admissible
from contactos import UNIT, T, allowance, ceil_root, one_length


@cache
def pairs(e, f):
    # Excursions (0,a) and (b,c), reconnection by arcs (a,b) and (c,0).
    possibilities = set()
    for a, b, c in permutations(range(1, 10), 3):
        m, n = min(a,10-a), min(abs(b-c),10-abs(b-c))
        if not all(admissible(j) for j in (e+m,e+10-m,f+n,f+10-n)):
            continue
        if a < b < c:
            h = b-a+10-c
        elif c < b < a:
            h = a-b+c
        elif min(b,c) < a < max(b,c):
            h = abs(a-b) + (c if c < a else 10-c)
            if not admissible(e+f+10-h):
                continue
        else:
            continue
        if admissible(e+f+h):
            possibilities.add((m,n,h))
    return possibilities


def try_table():
    bound = {}
    for d in range(17,171):
        if not admissible(d): continue
        cap = (2 << d.bit_length())//3 - d
        for r in (5,9):
            choices = [(i-m,q-r+2*m) for i,q in bound.items()
                       for m in range(1,r//2+1) if admissible(i+r-2*m)]
            dp = {0:0}
            for v in range(1,r//2+1):
                nxt = {}
                for x,u in dp.items():
                    for e,z in choices:
                        if x+e<d:
                            nxt[x+e] = max(nxt.get(x+e,-10**6),u+z)
                dp = nxt
                if v<2 or (d==42 and r==9 and v==3): continue
                for h in range(v,r-v+1):
                    if d-h in dp:
                        cap = max(cap,dp[d-h]+(5*v-2*h if r==5 else 3*v-h))
        for e in range(12,d-13):
            for f in range(e,d-e-1):
                for m,n,h in pairs(e,f):
                    if e+f+h == d:
                        cap = max(cap,bound[e+m]+bound[f+n]-20+2*m+2*n+6-h)
        bound[d] = cap
        if d<65:
            assert cap <= allowance(d)
    return bound


if __name__ == '__main__':
    q = try_table()
    def fee(d):
        base = one_length(d)[2]*UNIT*(1+T)
        return ceil_root(base**10*T**(5*(d-2)-q[d]),10)
    rows = [sum(fee(d) for d in range(b+1,4*b//3+1)) for b in (64,128)]
    print('isolated 10-cycle diagnostic', rows, 'over budget',sum(rows)-10_500_000)
    assert sum(rows) > 10_500_000
