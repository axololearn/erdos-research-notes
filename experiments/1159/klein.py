"""Identify the six normalized outputs by explicit affine coordinate changes."""
from collections import Counter
from itertools import permutations, product
from pathlib import Path


def normal(x, y, z):
    unit = pow(z or x or y, -1, 11)
    return tuple(unit * v % 11 for v in (x, y, z))


def klein():
    pts = {(1, 0, 0)}
    for u in (1, -1):
        pts.add((1, u, 0))
        for v in (6, -6):
            pts.add((1, u, v))
    return {normal(*p) for w in pts for p in permutations(w)}


def identify(s, target):
    base = next(p for p in s if p[2])
    for a,b,c,d in product(range(11), repeat=4):
        if (a*d-b*c) % 11 == 0:
            continue
        mids = {normal((a*x+b*y) % 11, (c*x+d*y) % 11, z)
                for x,y,z in s if not z}
        if not mids <= target:
            continue
        for X,Y,Z in target:
            if not Z:
                continue
            u = (X - a*base[0] - b*base[1]) % 11
            v = (Y - c*base[0] - d*base[1]) % 11
            image = {normal((a*x+b*y+u*z)%11, (c*x+d*y+v*z)%11, z)
                     for x,y,z in s}
            if image == target:
                return (a,b,u,c,d,v)
    raise AssertionError("not identified")


def main():
    s = klein()
    assert len(s) == 21
    lines = {normal(i,j,k) for i,j,k in product(range(11), repeat=3) if i or j or k}
    hist = Counter(sum((a*x+b*y+c*z)%11 == 0 for x,y,z in s)
                   for a,b,c in lines)
    assert hist == {1:84, 3:28, 4:21}
    rows = Path(__file__).with_name("all21.txt").read_text().splitlines()
    assert rows[5] == "solutions 6" and len(rows) == 12
    for row in rows[6:]:
        key, slope, *indices = row.split()
        assert key == "set" and len(indices) == 17
        t = {divmod(int(i),11)+(1,) for i in indices}
        t.update({(0,1,0),(1,0,0),(1,1,0),(1,int(slope),0)})
        assert len(t)==21
        print(slope, *identify(s, t))


if __name__ == "__main__":
    main()
