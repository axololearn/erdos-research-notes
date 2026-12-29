"""Check every red subset by a bit table, independently of insert.py."""
from itertools import combinations
from subprocess import check_output
from sys import argv


def verify(n, code):
    assert code[0] == n + 63
    edges = []
    for i, j in combinations(range(n), 2):
        # graph6 scans columns. Read indexed bit for this unordered pair.
        b = j * (j-1) // 2 + i
        if (code[1 + b//6] - 63) >> (5 - b%6) & 1:
            edges.append((1 << i) + (1 << j))
    assert all(sum(bool(e & (1<<v)) for e in edges) >= 2 for v in range(n))
    cliques = []
    for s in range(1 << n):
        r = s.bit_count()
        if sum(e & s == e for e in edges) == r*(r-1)//2:
            assert r <= 3
            cliques.append(s)
    req = [c for c in cliques if not any(c != d and (c & d) == c for d in cliques)]
    all_rows = (1 << (1 << len(edges))) - 1
    red = {e: (all_rows // ((1 << (1 << i)) + 1)) << (1 << i)
           for i, e in enumerate(edges)}
    todo = all_rows
    covered = {}
    for c in req:
        hit = 0
        tr = all_rows
        for e in edges:
            if c & e == e:
                hit |= red[e]
                tr &= red[e]
        covered[c] = hit
        if c.bit_count() == 3:
            todo &= ~tr
    for s in range(1 << n):
        ok = todo
        for e in edges:
            if e & s == e:
                ok &= ~red[e]
        for c in req:
            if not c & s:
                ok &= covered[c]
        todo &= ~ok
    assert not todo, (code, todo.bit_length()-1)
    return 1 << len(edges)


if __name__ == '__main__':
    for n in range(3,8):
        codes = check_output([argv[1], '-qckd2', str(n)]).splitlines()
        print(n, len(codes), sum(verify(n,c) for c in codes))
