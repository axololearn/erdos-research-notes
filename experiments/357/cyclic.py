"""Check the four-hit type bound in cyclic examples, including small characteristic.

The routine checks distinct possible slopes modulo L (modulo p-1 for Ruzsa).
It permits any starting point and all nonzero first displacements modulo L.
"""
from itertools import product, combinations
from collections import defaultdict
from math import gcd


def require(ok):
    if not ok:
        raise ArithmeticError("invariant violated")


def cyclic(p, d, n):
    q = p**d
    m = d*n
    one = (1,) + (0,)*(m-1)
    # Try monic relations until successive powers from 1 visit all nonzero
    # vectors and return to 1, so the quotient ring is a field.
    for c in product(range(p), repeat=m):
        if c[0] == 0:
            continue
        orbit = [one]
        while True:
            x = orbit[-1]
            y = tuple(((x[i-1] if i else 0) - x[-1]*c[i]) % p for i in range(m))
            if y == one:
                break
            orbit.append(y)
        if len(orbit) == p**m - 1:
            break
    require(len(orbit) == p**m - 1)
    L = len(orbit)
    if n == 3:
        return L//(q-1), [i for i in range(L//(q-1))
                          if all((a+b+c) % p == 0 for a, b, c in
                                 zip(orbit[i], orbit[i*q % L], orbit[i*q*q % L]))]
    if n == 2:
        sub = set(orbit[::q+1]) | {(0,)*m}
        return L, [i for i, x in enumerate(orbit)
                   if tuple((v-u) % p for v, u in zip(x, orbit[1])) in sub]
    require(d == n == 1)
    return p*L, [i for i in range(p*L) if i % p == orbit[i % L][0]]


def check(p, d, n):
    q = p**d
    L, marks = cyclic(p, d, n)
    require(len(marks) == q + n-2)
    require(len({(a-b) % L for a, b in product(marks, repeat=2) if a != b})
            == len(marks)*(len(marks)-1))
    total = peak = 0
    for w in (1, L-1, next(k for k in range(2, L) if gcd(k, L) == 1)):
        rows = [(w*x) % L for x in marks]
        starts = {(y-x) % L: x for x in rows for y in rows if y != x}
        for a, b, h in combinations(range(1, min(6, q)), 3):
            found = defaultdict(set)
            for s, g in product(range(a), range(L)):
                x = starts.get((a*g+s) % L)
                if x is None:
                    continue
                candidates = ((y-b*g-x) % L for y in rows)
                for u in candidates:
                    if not (0 < a*u-b*s < q):
                        continue
                    for z in rows:
                        v = (z-h*g-x) % L
                        if 0 < a*v-h*s < q and 0 < (b-a)*(v-s)-(h-a)*(u-s) < q:
                            found[s, u, v].add(g if n > 1 else g % (p-1))
            for slopes in found.values():
                require(len(slopes) <= ((a+b)*(a+h) if n > 1 else h))
                total += 1
                peak = max(peak, len(slopes))
    return total, peak


if __name__ == "__main__":
    print("q  model  realized_types  max_slope_count")
    for p, d in [(2, 2), (5, 1), (7, 1), (2, 3), (3, 2), (11, 1),
                 (13, 1), (2, 4), (17, 1), (19, 1), (23, 1)]:
        for n in range(1 if d == 1 else 2, 4):
            tag = {1: "Ruzsa", 2: "Bose", 3: "Singer"}[n]
            print(p**d, tag, *check(p, d, n))
