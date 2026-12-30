"""Sharpness of the four-vertex pure path bound. No dependence on primality tables."""
from itertools import combinations
from math import isqrt

def prime(m):
    return m >= 2 and all(m % k for k in range(2, isqrt(m)+1))

def check(e):
    E = 1 << e
    t = 2
    p, r = E-1, (E+1)//3
    assert 3*r == E+1
    vertices = (8*r, 3*E, 4*p, 5*E)
    assert len(set(vertices)) == 4 and min(vertices) >= 300*t**3
    for a, b in combinations(sorted(vertices), 2):
        assert b-a < t or b % (b-a)
    slots = []
    for y in vertices:
        w = y//(y & -y)
        assert prime(w) and w >= t
        slots.append({z for z in (y-w, y+w) if 1 <= z <= 5*E})
    assert [len(g) for g in slots] == [2, 2, 2, 1]
    for i,j in combinations(range(4),2):
        assert len(slots[i] & slots[j]) == int(j == i+1)
    assert len(set.union(*slots)) == 4
    print('e', e, 'vertices', *vertices, 'slots', *sorted(set.union(*slots)))

if __name__ == '__main__':
    for e in (13, 17, 19, 31):
        check(e)
