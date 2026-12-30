"""Finite independent checks of the residue minima and the interval defect.
Only the Python standard library is needed. No asymptotic estimates are tested.
"""
from fractions import Fraction
from math import isqrt, lcm, prod


def primes(n):
    return [p for p in range(2, n + 1) if all(p % j for j in range(2, isqrt(p) + 1))]


def grid(n, d):
    ell = lcm(*range(1, n + 1))
    vals = {0}
    for j in range(1, n + 1):
        vals = {v + c * (ell // j) for v in vals for c in range(d + 1)}
    return ell, vals


def rows(n, d, ell):
    for p in primes(n):
        q = p
        while p * q <= n:
            q *= p
        k = n // q
        assert k < p and q * q > n
        local_den, local_vals = grid(k, d)
        factor, rem = divmod(ell, local_den * q)
        assert rem == 0
        out = {}
        for t in local_vals:
            z = factor * t
            r = z % p
            out[r] = min(z, out.get(r, z))
        yield p, out


def moments(vals):
    vals = list(vals)
    mu = Fraction(sum(vals), len(vals))
    return mu, Fraction(sum(x*x for x in vals), len(vals)) - mu*mu


def check(n, d):
    ell, vals = grid(n, d)
    rad = prod(primes(n))
    lo, hi = {}, {}
    for z in vals:
        r = z % rad
        lo[r] = min(z, lo.get(r, z))
        hi[r] = max(z, hi.get(r, z))
    model = list(rows(n, d, ell))
    tot = d * sum(ell // j for j in range(1, n+1))
    assert prod(len(row) for p, row in model) == len(lo)
    for r in lo:
        assert lo[r] == sum(row[r % p] for p, row in model)
        assert hi[r] == tot - lo[(tot-r) % rad]
    mu, var = moments(lo.values())
    local = [moments(row.values()) for p, row in model]
    assert mu == sum(pair[0] for pair in local)
    assert var == sum(pair[1] for pair in local)
    hull = sum(1 + (hi[r]-lo[r])//rad for r in lo)
    assert hull == len(lo) * (1 + (tot - 2*mu)/rad)
    holes = hull - len(vals)
    assert holes >= 0
    # Locate the most interior missing point by looking only at gaps.
    prev, depth = {}, 0
    for z in sorted(vals):
        r = z % rad
        if r in prev and z - prev[r] > rad:
            left, right = prev[r]+rad, z-rad
            center = lo[r]+((hi[r]-lo[r])//(2*rad))*rad
            mid = max(left, min(center, right))
            depth = max(depth, min(mid-lo[r], hi[r]-mid))
        prev[r] = z
    assert bool(depth) == bool(holes)
    return len(vals), len(lo), mu/ell, var/ell**2, holes, Fraction(depth, ell)


if __name__ == "__main__":
    print("d n values classes mean variance missing_in_hulls max_depth")
    count = 0
    for d, stop in [(1, 18), (2, 13), (3, 10)]:
        for n in range(1, stop + 1):
            data = check(n, d)
            count += 1
            if n >= stop-3 or n in (1, 4):
                print(d, n, *data)
    print("checked", count)
