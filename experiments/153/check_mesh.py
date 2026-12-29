"""Check explicit small instances of the elementary P153AllGap construction."""
from itertools import combinations_with_replacement
from math import isqrt


def prime_after(a):
    for p in range(a + 1, 2*a + 1):
        if all(p % d for d in range(2, isqrt(p) + 1)):
            return p
    raise ValueError(a)


def parabola(p, n):
    return [2*p*i + (i*i % p) for i in range(n)]


def verify(n):
    s = isqrt(n) + 1
    m = n - 2*s
    p, q = prime_after(2*s), prime_after(m)
    core = parabola(q, m)
    W = core[-1]
    small = parabola(p, 2*s)
    tips = small[::2] + [W - (x - small[1]) for x in small[1::2]]
    forbidden = {abs(x-y) for x in tips for y in tips if x != y}
    colors = {}
    for x in core:
        used = {c for y, c in colors.items() if x-y in forbidden}
        assert len(used) <= 102
        colors[x] = next(c for c in range(103) if c not in used)
    scale = 1030
    A = [scale*x for x in tips] + [scale*x+1+3*c for x, c in colors.items()]
    assert len(A) == len(set(A)) == n
    sums = sorted(x+y for x, y in combinations_with_replacement(A, 2))
    gaps = [b-a for a, b in zip(sums, sums[1:])]
    assert 0 < min(gaps) <= max(gaps) <= scale*(18*p+2) <= 79000*isqrt(n)
    print(n, s, p, q, max(colors.values()) + 1, max(gaps), 79000*isqrt(n))


if __name__ == "__main__":
    print("n s p q colours max theoretical")
    for size in (400, 401, 499, 529, 600, 900, 1024, 1025):
        verify(size)
