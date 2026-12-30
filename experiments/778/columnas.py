"""Exact recurrence through eight rows for the attack in column game 778.
Only states sorted by counts are identified. The pivot is already taken.
"""
from functools import cache
from itertools import combinations
from fractions import Fraction as Q
from math import comb

@cache
def replies(left):
    if not left:
        return {()}
    out = set()
    # Bob takes an arbitrary free row. Red then takes a least used row.
    for b in set(left):
        other = list(left)
        other.remove(b)
        if not other:
            out.add((b,))
        else:
            a = other.pop(0)
            for values in replies(tuple(other)):
                out.add(tuple(sorted(values + (b, a+1))))
    return out

@cache
def moment(x, r):
    return sum((Q(1, 2**sum(sub)) for sub in combinations(x, r)), Q())

def run(d, steps):
    states = {(0,)*(d-1)}
    for m in range(1, steps+1):
        nxt = set()
        for x in states:
            for y in replies(x):
                assert sum(y)-sum(x) == (d-2)//2
                for r in range(2, d):
                    a = 1 - (1-Q(1, 2**r))*Q(r-1,2*r)
                    assert moment(y,r) <= a*moment(x,r)
                nxt.add(y)
        states = nxt
        mins = [min(x[r-1] for x in states) for r in range(2, d)]
        # Chord inequality with exp(-lambda)=1/2, exact rationals.
        for r, val in enumerate(mins, 2):
            factor = 1-(1-Q(1, 2**r))*Q(r-1, 2*r)
            assert Q(1, 2**(val*r)) <= comb(d-1, r)*factor**m
        if m <= 4 or m == steps or mins[0] >= d//2:
            print(d, m, len(states), *mins)
        if mins[0] >= d//2:
            # Every other row, except the pivot and a row of minimum count,
            # can absorb ALL its internal edges blue.
            for y in states:
                assert all(m+1 + (2*z-m) - (d-1) > 0 for z in y[1:])
            break
    return states

if __name__ == "__main__":
    for d in (4,6,8):
        run(d,18)
