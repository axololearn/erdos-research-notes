"""Enumerate possible ambient graphs on the neighbours in a minimal Ramsey core.

Build nauty 2.8.9 geng, then python3 -B links.py path/to/geng.
Output is exploratory only. No Ramsey number computation.
"""
import sys
import subprocess
from itertools import combinations
from collections import Counter, defaultdict


def parse6(s):
    n = ord(s[0]) - 63
    a = [0] * n
    i = 0
    for y in range(n):
        for x in range(y):
            if (ord(s[1 + i // 6]) - 63) & (32 >> (i % 6)):
                a[x] |= 1 << y
                a[y] |= 1 << x
            i += 1
    return a


def indep(a, subset=None):
    if subset is None:
        subset = (1 << len(a)) - 1
    yield ()
    while subset:
        bit = subset & -subset
        v = bit.bit_length() - 1
        subset ^= bit
        for t in indep(a, subset & ~a[v]):
            yield (v,) + t


def bip(a):
    col = {}
    for v in range(len(a)):
        if v in col:
            continue
        col[v] = 0
        q = [v]
        for u in q:
            for w in range(len(a)):
                if a[u] >> w & 1:
                    if w not in col:
                        col[w] = col[u] ^ 1
                        q.append(w)
                    elif col[w] == col[u]:
                        return False
    return True


def H(s):
    return sum(s >= t for t in [1,3,6,9,14,18,23,28,36,41])


def w(c,d=8):
    return c+H(d-1-c)-4


def star(a,deg=None,weights=None):
    if weights is None:
        weights = [w(b.bit_count()) for b in a]
    return max((len(I)+sum(sorted((weights[v] for v in I),reverse=True)[:3]) for I in indep(a)
                if len(I) >= 3),default=0)


def graphs(n):
    for line in subprocess.check_output([sys.argv[1],'-qt','-d2',str(n)],text=True).splitlines():
        a = parse6(line)
        if not bip(a):
            yield line,a


if __name__=="__main__":
    for n in range(8,12):
        A = Counter()
        B = defaultdict(list)
        for line,a in graphs(n):
            d = [x.bit_count() for x in a]
            s = star(a)
            A[s] += 1
            if s <= 7:
                B[sum(d)-3*n].append((line,''.join(map(str,sorted(d))),s))
        print(n,'star', sorted(A.items()))
        print('defects', [(j,len(b)) for j,b in sorted(B.items())])
        for j,b in sorted(B.items()):
            if j>=0:
                print(j,b[:24])
