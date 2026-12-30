"""Necessary local profiles for a five-class cut on 32 points."""
from itertools import combinations_with_replacement


def profiles(u):
    m = 19-u
    for b in combinations_with_replacement((6,8,10,12), m):
        if max(b) >= m or sum(b) % 6:
            continue
        h = [m-1-d for d in b]
        if sum(h) < u*(m-u+1):
            continue
        if sum(d*(d-6)+r*(r-1-max(0,5-u))-d*r for d,r in zip(b,h)) < 0:
            continue
        x, i, j, y = (b.count(d) for d in (6,8,10,12))
        if 6*x > 3*i+5*j+6*y or 6*y > 3*j+5*i+6*x+9*u:
            continue
        if y and u > 6:
            continue
        if 6*x+(6-u)*y-x*y > sum(max(0, d-y, 18-d-u-x) for d in b if d in (8,10)):
            continue
        yield x, i, j, y


if __name__ == '__main__':
    for u in range(1,13):
        s = list(profiles(u))
        print(u, len(s), s if u not in range(2,7) else '')
