"""One descent in an integral box, and tests of the sharp one-step ratio."""
from fractions import Fraction
from random import Random


def dot(a, t):
    return sum(x*y for x,y in zip(a,t))


def move(a, m, t):
    n = len(a)
    v = [x if 2*x <= y else x-y for x,y in zip(t,m)]
    assert 0 not in v
    scores = sorted((sum(a[i]*v[i] for i in range(n) if mask >> i & 1),mask)
                    for mask in range(1 << n))
    best = None
    prev_bad = False
    for (s,u),(z,w) in zip(scores,scores[1:]):
        if s == z and not w & ~u:
            u,w = w,u
        bad = not (w & ~u)
        if bad:
            h = [0 if u >> i & 1 and v[i] < 0 and not w >> i & 1 else
                 t[i]+v[i]*((u>>i & 1)-(w>>i & 1)) for i in range(n)]
        else:
            h = [t[i]+v[i]*((u>>i & 1)-(w>>i & 1)) for i in range(n)]
        assert all(0 <= x <= y for x,y in zip(h,m))
        assert any(x in (0,y) for x,y in zip(h,m))
        diff = dot(a,t)-dot(a,h)
        assert diff >= z-s
        if s == z:
            assert not diff
            return h
        if prev_bad and bad:
            assert len(set(y for y,_ in scores)) < len(scores)
        prev_bad = bad
        if best is None or diff < best[0]:
            best = diff, h
    assert (best[0] << (n-1)) <= dot(a,t)
    return best[1]


rng = Random(312)
for n in range(1,10):
    for _ in range(100):
        a = [rng.randrange(1,800) for _ in range(n)]
        m = [rng.randrange(2,20) for _ in range(n)]
        t = [rng.randrange(1,y) for y in m]
        move(a,m,t)
    for M in (5,30,10000):
        a = [M << j for j in range(n-1)] + [1]
        m = [2]*(n-1)+[M]
        t = [1]*(n-1)+[M-1]
        z = move(a,m,t)
        assert dot(a,t)-dot(a,z)==M-1
    print(n, Fraction(M-1,dot(a,t)))
