"""Exact exploratory checks of the progression-minimum inequality at small N."""
from math import prod, isqrt


def oddpart(n):
    return n // (n & -n)


def base(d):
    p = next((k for k in range(3, isqrt(d)+1, 2) if d % k == 0), d)
    while d % p == 0:
        d //= p
    return p if d == 1 else 1


def run(n):
    # t=2, T=1. The proof only asserts the theorem above its cutoff.
    rows = [x for x in range(2, n+1, 2) if oddpart(x)**2 >= n]
    powers = [d for d in range(3, n+1, 2) if base(d) > 1]
    marks = {x: {x+u*d for d in range(3, oddpart(x)+1, 2)
                 if x % d == 0 for u in (-1, 1) if x+u*d <= n} for x in rows}
    allowed = {x: [y for y in rows if y>x and x % (y-x)] for x in rows}

    def sets(s, rest):
        yield s
        for x in rest:
            yield from sets(s+(x,), [y for y in rest if y in allowed[x]])

    num = badcases = withpair = failures = 0
    for s in sets((), rows):
        num += 1
        U = set().union(*(marks[x] for x in s))
        signal = [oddpart(x) for x in s if x+oddpart(x)>n
                  and oddpart(x)**2 < n*base(oddpart(x))]
        if n**len(s)*prod(d*d for d in signal) > n**len(U)*prod(n*base(d) for d in signal):
            failures += 1
        for d in powers:
            sd = [x for x in s if x % d == 0]
            ud = {z for z in U if z % d == 0}
            if len(ud) >= 2*len(sd):
                continue
            badcases += 1
            assert len(ud) == 2*len(sd)-1
            assert oddpart(min(sd)) == d
            y = max(sd)
            assert y+d > n
            if oddpart(y) > d:
                withpair += 1
                z = y-oddpart(y)
                assert any(abs(x-z) == d and x < y for x in sd)
    return num, badcases, withpair, failures


if __name__ == "__main__":
    print("N sets bad_levels nontrivial_last violations")
    for n in (12, 18, 24, 30, 36, 42, 48, 54, 60):
        print(n, *run(n))
