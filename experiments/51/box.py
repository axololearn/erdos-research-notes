"""Exact valuation-box tests for restricted totient fibres. No external packages."""
from functools import cache
from itertools import product
from math import isqrt, prod


@cache
def prime(n):
    if n < 2 or n % 2 == 0:
        return n == 2
    return all(n % u for u in range(3, isqrt(n) + 1, 2))


def val(n, p):
    assert n > 0 and p > 1
    k = 0
    while n % p == 0:
        k += 1
        n //= p
    return k


def divisors(n):
    a = 2
    result = [1]
    while a*a <= n:
        if n % a == 0:
            d = val(n, a)
            n //= a**d
            result = [b*a**e for b in result for e in range(d+1)]
        a += 1
    return sorted(result + [n*b for b in result]) if n > 1 else sorted(result)


def fibre(a):
    bases = [d+1 for d in divisors(a) if prime(d+1)]

    def visit(index, rest, m, previous):
        if rest == 1:
            yield m, previous
        for i in range(index, len(bases)):
            q = bases[i]
            if q-1 > rest:
                break
            if rest % (q-1):
                continue
            r = rest // (q-1)
            power = q
            while True:
                yield from visit(i+1, r, m*power, previous + (q,))
                if r % q:
                    break
                power *= q
                r //= q
    yield from visit(0, a, 1, ())


def check(P, T):
    assert all(p % 4 == 3 and prime(p) for p in P)
    s = len(P)
    A, M = prod(p-1 for p in P), prod(P)
    whole = A*M**(2*T)
    eligible = {d+1 for d in divisors(whole)
                if any(d % p == 0 for p in P) and d+1 not in P and prime(d+1)}
    data, seen = [], 0
    for t in product(range(T, 2*T), repeat=s):
        n = prod(p**(e+1) for p, e in zip(P, t))
        a = n//M*A
        smaller, lost, found = False, False, False
        trades = []
        for m, supp in fibre(a):
            seen += 1
            assert m*prod(p-1 for p in supp) == a*prod(supp)
            found |= m == n
            smaller |= m < n
            J = set(P) - set(supp)
            if not J:
                assert m >= n
                continue
            lost = True
            Q = set(supp) - set(P) - {2}
            assert sum(val(q-1, 2) for q in Q) <= len(J)
            for i, p in enumerate(P):
                if p in J:
                    assert t[i] + sum(val(r-1, p) for r in J) == sum(
                        val(q-1, p) for q in Q)
            trades.append((J, Q))
        assert found
        data.append((smaller, lost, trades))
    small, omit = [sum(d[i] for d in data) for i in range(2)]

    for D in range(1, 2+(T-1)//s):
        def code(q):
            return tuple(val(q-1, p)//D for p in P)

        U = [set() for _ in range(s+1)]
        for q in eligible:
            u = code(q)
            if any(u):
                U[val(q-1, 2)].add(u)
        for _, _, trades in data:
            for J, Q in trades:
                used = [q for q in Q if any(code(q))]
                assert used
                for q in used:
                    assert code(q) in U[val(q-1, 2)]
                for i, p in enumerate(P):
                    if p in J:
                        left = sum(val(q-1, p) for q in Q)
                        err = left - D*sum(code(q)[i] for q in used)
                        assert 0 <= err <= len(J)*(D-1)
        counts = [len(U[h]) for h in range(1, s+1)]
        upper = s*(1+s)**s * sum(c*D**h*T**(s-h)
                                  for h, c in enumerate(counts, 1))
        assert small <= omit <= upper
        print(P, T, D, T**s, seen, small, omit, len(eligible), counts)


if __name__ == "__main__":
    # Direct comparison on a separate range, using the defining count for phi.
    from math import gcd
    for m in range(1, 401):
        a = sum(gcd(i, m) == 1 for i in range(1, m+1))
        assert sum(n == m for n, _ in fibre(a)) == 1
    for P, T in [((3,), 8), ((7,), 6), ((3, 7), 4), ((7, 11), 3),
                 ((3, 7, 11), 2), ((7, 11, 19), 1)]:
        check(P, T)
