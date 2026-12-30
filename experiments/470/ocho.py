"""Exclude odd squarefree weird numbers having at most eight prime factors.
Usage: python3 experiments/470/ocho.py
No cutoff on the size of a potential counterexample. See notes/470/ocho.md.
"""
from collections import Counter
from math import gcd, prod

if not __debug__:
    raise RuntimeError("Enable assertions")


def odd_primes(cap):
    composite = bytearray(cap + 1)
    for p in range(3, cap + 1, 2):
        if not composite[p]:
            yield p
            for u in range(p*p, cap + 1, 2*p):
                composite[u] = 1


P = list(odd_primes(80000))
stats = Counter()


def central(proper):
    # Use exact subset sums up to a threshold, then translations.
    threshold = 40000 if len(proper) >= 62 and proper[16] >= 1151 else 256
    s, z, L = 0, 1, 0
    for d in proper:
        if s >= threshold and s >= 2*L and d <= s - 2*L + 1:
            s += d
        else:
            # Do not use the exact branch after an interval shortcut.
            if s + 1 != z.bit_length() or d > 30000:
                return None
            s += d
            z |= z << d
            L = (~z & ((1 << (s//2 + 1))-1)).bit_length()
    if s < 2*L:
        return None
    hit = [i for i in range(L+1) if (z >> i) & 1]
    assert hit[0] == 0 and hit[-1] == L
    g = max([b-a for a,b in zip(hit,hit[1:])] + [1])
    return L, g, z


def gaps(G,L,z):
    return [e for e in range(G,L,G) if e % 4 == 2 and not ((z >> e) & 1)]


def uniform(m,sigma,t,data):
    if not data:
        return False
    L,g,z = data
    S = sigma - m
    G = gcd(2*m,sigma)
    T = S - 2*L + 1
    if L > m or m > T+3*S or gaps(G,L,z):
        return False
    if 2*t*g*(S+G) <= G*T:
        stats['direct extensions'] += 1
        return True
    if (2*t*(S+G) <= G*T and 2*t*g*(S+G) <= G*(S+T)
            and S >= 4*L and T >= g*(2*t*(2*g+1)+2*L-1)):
        stats['extensions with two translates'] += 1
        return True
    return False

def two_left(m,sigma,start,data):
    L,g,z = data
    D = 2*m-sigma
    S = sigma-m
    T = S-2*L+1
    assert L <= m and m <= T+3*S and 4*m*g <= D*T
    missing = gaps(gcd(2*m,sigma),L,z)
    for r in P[start:]:
        A,M = sigma*(r+1),m*r
        H = 2*M-A
        if H <= 0:
            assert -H not in missing
            continue
        if A*(r+1) <= 2*M*r:
            stats['suffix of at most two primes'] += 1
            return
        assert A*g <= H*(A-M-2*L+1)
        for e in missing:
            assert (A-e) % H or (A-e)//H <= r
    raise AssertionError('increase sieve')


def search(ds,start,t):
    m,sigma = ds[-1],sum(ds)
    if sigma >= 2*m:
        L,g,z = central(ds[:-1])
        e = sigma-2*m
        assert L <= e <= sigma-m-L or (e < L and (z >> e) & 1)
        stats['semiperfect prefixes'] += 1
        return
    if not t:
        return
    def deficient(j):
        qs = P[j:j+t]
        assert len(qs) == t
        return sigma*prod(q+1 for q in qs) <= 2*m*prod(qs)
    if deficient(start):
        return
    if t <= 5:
        data = central(ds[:-1])
        if uniform(m,sigma,t,data):
            return
        if t == 2:
            return two_left(m,sigma,start,data)
    for j in range(start,len(P)-t+1):
        if deficient(j):
            return
        p = P[j]
        search(sorted(ds+[p*d for d in ds]),j+1,t-1)
    raise AssertionError('increase sieve')


if __name__ == '__main__':
    search([1],0,8)
    for key,count in sorted(stats.items()):
        print(key,count)
    print('All branches certified.')
