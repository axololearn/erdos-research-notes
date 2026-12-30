"""Ensayo exacto de las dos series en notes/1210/paridad.md, grados pequeños."""
from fractions import Fraction as F
from itertools import count
from math import ceil, exp, isqrt


def primes(start):
    for p in count(start):
        if all(p % t for t in range(2, isqrt(p) + 1)):
            yield p


def exponential(a):
    # (exp A)' = A' exp A
    b = [F(1)]
    for j in range(1, len(a)):
        b.append(sum(k * a[k] * b[j - k] for k in range(1, j + 1)) / j)
    return b


def check(J, N):
    stream = primes(ceil(exp(J)))
    p = next(stream)
    used = {}
    u = [F(0)] + [F(1, j) if j < J else F(0) for j in range(1, N + 1)]
    v = [F(0)] * (N + 1)
    for j in range(J, N + 1):
        v[j] = F(1, j)
        for t, degree in used.items():
            k, r = divmod(j, degree)
            if not r:
                v[j] -= F(1, k * t**k)
        assert v[j] >= 0
        while F(1, p) <= v[j]:
            used[p] = j
            v[j] -= F(1, p)
            p = next(stream)
    pos = exponential([x + y for x, y in zip(u, v)])
    neg = exponential([x - y for x, y in zip(u, v)])
    twice = exponential([2*x for x in u])
    signed = [twice[j] - (twice[j-1] if j else 0) for j in range(N + 1)]
    labels = [(1, 0, 1)]
    for t, degree in used.items():
        for m, j, sign in labels[:]:
            for k in range(1, (N-j)//degree + 1):
                labels.append((m*t**k, j+k*degree, -sign if k == 1 else 0))
    plus = {m: pos[N-j] / m for m, j, sign in labels}
    minus = {m: sign * neg[N-j] / m for m, j, sign in labels}
    assert len(labels) == len(plus) == len(minus)
    assert sum(plus.values()) == 1 and sum(minus.values()) == signed[N]
    assert all(abs(minus[m]) <= plus[m] for m in plus)
    # Los únicos módulos con algún múltiplo presente son las etiquetas mismas.
    divisors = {}
    signed_divisors = {}
    for m in plus:
        factors = [t for t in used if t <= isqrt(m) and m % t == 0]
        ds = [1]
        a = m
        for t in factors:
            power = t
            old = ds[:]
            while a % t == 0:
                a //= t
                ds.extend(d*power for d in old)
                power *= t
        if a > 1:
            ds += [d*a for d in ds]
        for q in ds:
            divisors[q] = divisors.get(q, 0) + plus[m]
            signed_divisors[q] = signed_divisors.get(q, 0) + minus[m]
    assert set(divisors) == set(plus)
    for q in divisors:
        assert divisors[q] == F(1, q)
        row = signed[:]
        a = q
        for t, j in used.items():
            if a == 1:
                break
            if a % t:
                continue
            a //= t
            if a % t == 0:
                row = [F(0)] * (N+1)
                break
            # Multiplicar por -X_t/(1-X_t).
            for k in range(j, N+1):
                row[k] += row[k-j] / t
            row = [F(0)] * j + [-x/t for x in row[:N+1-j]]
        assert signed_divisors[q] == row[N]
    print(J, N, len(used), len(labels), 'ok')


if __name__ == "__main__":
    for args in [(2, 6), (3, 8), (4, 9)]:
        check(*args)
