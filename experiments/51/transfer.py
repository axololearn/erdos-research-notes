"""Small exact examples of the transfer. These do not test asymptotic constants."""
from collections import Counter
from fractions import Fraction
from itertools import permutations
from math import isqrt, prod


def require(test):
    if not test:
        raise ArithmeticError("transfer failed")


def sieve(n):
    x = bytearray(b'\1') * (n + 1)
    x[:2] = bytes(2)
    for d in range(2, isqrt(n) + 1):
        if x[d]:
            x[d*d::d] = bytes((n-d*d)//d + 1)
    return x


def factor(n):
    require(n >= 1)
    out = []
    for d in range(2, isqrt(n) + 1):
        if d*d > n:
            break
        while n % d == 0:
            n //= d
            out.append(d)
    if n > 1:
        out.append(n)
    return out


def phi(bases):
    return prod(p**(e - 1) * (p - 1) for p, e in bases.items() if e)


def value(bases):
    return prod(p**e for p, e in bases.items())


def run(y, seed):
    Z, W, g = 13, 6, 6
    # Every carrier is 7 mod 36. Both 3 and 5 are absent in the seed.
    ds = (5, 7, 1)
    k = g**len(ds) * prod(ds)
    prime = sieve(2*y)
    small = Counter(seed)
    blocks = [b for p, e in small.items() for b in [p-1]+[p]*(e-1)]
    used, added = set(), set()
    kept, extra = Counter(), Counter()
    require(all(p <= Z for p in small))
    for b in blocks:
        solution = None
        for n in range(y//(k*b), (2*y-1)//(k*b)+1):
            q = 1 + k*b*n
            if q <= y or not prime[q] or q in added:
                continue
            labels = factor(n)
            if len(labels) > len(ds) or any(p <= 17 or p > isqrt(y) for p in labels):
                continue
            for sigmas in sorted(set(permutations(labels+[1]*(len(ds)-len(labels))))):
                local = {}
                for s, d in zip(sigmas, ds):
                    step = g*s*d
                    for c in range(y//(2*step), (y-1)//step+1):
                        p = 1 + c*step
                        if p <= y//2 or p % (W*g) != 7 or p in used or p in local or not prime[p]:
                            continue
                        if all(w > Z for w in factor(c)):
                            local[p] = c
                            break
                    else:
                        break
                if len(local) == len(ds):
                    solution = q, local
                    break
            if solution:
                break
        require(solution is not None)
        q, local = solution
        require(b*prod(p-1 for p in local) == (q-1)*prod(local.values()))
        print("block", b, "new", q, "carriers", *local)
        used.update(local)
        added.add(q)
        for c in local.values():
            extra.update(factor(c))
    for p in extra:
        kept[p] = 1+(p % 5)
    require(all(Z < p < y//2 for p in kept))
    left = kept + small + Counter(used)
    right = kept + extra + Counter(added)
    require(not {3, 5}.intersection(left))
    require(all(p > Z for p in right))
    require(all(prime[p] for p in left | right))
    require(phi(left) == phi(right) and value(right) < value(left))
    print("seed", sorted(seed.items()), "carriers", len(used), "added", len(added),
          "phi digits", len(str(phi(right))), "new min prime", min(right),
          "ratio per mille", 1000*value(right)//phi(right))


def grouped():
    # For an independent toy range, check grouping even with repeated templates.
    from itertools import product
    D = (1, 5, 7, 11, 13)
    B = (1, 2, 3, 5, 6, 7, 11, 12, 13)
    counts = Counter()
    mass = Fraction()
    for row in product(D, D, D, B):
        k = 27*prod(row)
        if (k + 3) % 13 < 5:
            counts[k] += 1
            mass += Fraction(1, prod(row))
    require(mass == sum(Fraction(27*n, k) for k, n in counts.items()))
    require(max(counts.values()) >= 6)
    print("grouped", len(counts), max(counts.values()), mass)


if __name__ == "__main__":
    grouped()
    run(2000000, {2: 3, 7: 2, 11: 1, 13: 1})
    run(4000000, {7: 3, 11: 2, 13: 2})
