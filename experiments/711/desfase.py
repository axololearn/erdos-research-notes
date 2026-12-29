"""Finite checks for the shifted observations. No asymptotic inference."""
from collections import Counter, defaultdict
from fractions import Fraction as F


def exponents():
    def poly(x):
        return x**3 - 4*x + 2

    lo, hi = F(16751308705, 10**10), F(16751308706, 10**10)
    assert poly(lo) < 0 < poly(hi)
    for alpha in (lo, hi):
        c = 1-1/alpha
        b = lambda a: c*a+(1-c)*c*(a-1)
        d = lambda a: ((3+c)*a-4)/(8+c)
        assert b(F(19,10)) < 1 and b(F(33,10)) < F(19,10)
        assert d(2+c) > (1+c)/3 and d(3) > F(2,3)
        values = (6-d(2+c), 6-d(3), 1-d(3), (3-2*c)/10, (3-2*c)/5)
        print("floors x 10^8:", [int(v*10**8) for v in values])


def test(k, removed):
    times = range(1,k+1)
    slopes = range(-15,16)
    Y = lambda p,t: p*p+p*t
    active = {(p,t) for p in slopes for t in times if not removed(p,t)}
    W = {t:{Y(p,t) for p in slopes if (p,t) in active} for t in times}
    E = {}
    for t in times:
        for u in times:
            counts = Counter(y % u for y in W[t])
            E[t,u] = sum(z*z for z in counts.values())
    diagonal = k*sum(map(len,W.values()))
    divisors = sum(sum((x-y)%u == 0 for u in times)
                   for row in W.values() for x in row for y in row if x != y)
    assert sum(E.values()) == diagonal + divisors
    for ell in (2,3,4,6):
        # Direct enumeration of all marks from meetings and all pairs of observations.
        groups = defaultdict(dict)
        actual = Counter()
        zero = 0
        for s in times:
            for p in slopes:
                for q in slopes:
                    if p == q or (p,s) not in active or (q,s) not in active or Y(p,s) != Y(q,s):
                        continue
                    P = p-ell*q
                    assert p not in groups[s,P]
                    groups[s,P][p] = q
                    for u in range(1,(k-s)//ell+1):
                        t,w = s+u,s+ell*u
                        if (p,t) in active and (q,w) in active:
                            assert Y(p,t)-Y(q,w) == u*P
                            actual[s,P,t,Y(p,t)] += 1
                            zero += (P == 0)
        tables = set()
        both = 0
        bound_twice = 0
        for s in times:
            for u in range(1,(k-s)//ell+1):
                t,w = s+u,s+ell*u
                pairs = [(y,z) for y in W[t] for z in W[w] if (y-z)%u == 0]
                assert 2*len(pairs) <= E[t,u]+E[w,u]
                both += len(pairs)
                bound_twice += E[t,u]+E[w,u]
                for y,z in pairs:
                    P = (y-z)//u
                    if (s,P) in groups:
                        tables.add((s,P,t,y))
        assert set(actual) <= tables
        assert len(tables) <= both <= bound_twice//2 <= sum(E.values())
        print(ell, len(groups), sum(actual.values()), zero, len(tables), both,
              bound_twice//2, sum(E.values()))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    exponents()
    test(20, lambda p,t: False)
    test(20, lambda p,t: (p+2*t)%7 == 0)
