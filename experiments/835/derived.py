"""Compare products and sums of indicators on a fixed four-set, after deletion."""
from collections import Counter
from itertools import combinations
from orientation import systems


def mask(L):
    return sum(1 << x for x in L)


def check(k):
    A = systems(k)
    X = range(2*k)
    stats = Counter()
    total = 0
    unequal = 0
    first = None
    for Q in combinations(X,4):
        q = mask(Q)
        W = [x for x in X if x not in Q]
        pairs = [mask((Q[0], u)) for u in Q[1:]]
        for T in combinations(W,k-3):
            t = mask(T)
            counts = []
            linear = []
            witnesses = []
            for p in pairs:
                both = []
                n = 0
                for z in W:
                    if z not in T:
                        u = t | (1<<z)
                        a,b = (p | u) in A, ((q^p) | u) in A
                        n += a+b
                        if a and b:
                            both.append(z)
                assert len(both) <= 1
                witnesses.append(both)
                linear.append(n)
                counts.append(len(both))
            assert len(set(linear)) == 1
            stats[sum(counts)] += 1
            unequal += max(counts)-min(counts)
            total += 1
            if first is None and len(set(counts)) > 1:
                first = Q,T,witnesses,linear
    print(k,len(A),total,unequal,sorted(stats.items()),first)


if __name__ == '__main__':
    assert __debug__
    check(4)
    check(6)
