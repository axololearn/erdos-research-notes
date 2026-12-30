"""Exact phase and short-sum checks on even indices for problem 357."""
from fractions import Fraction
from collections import Counter

N = 12271
SHIFTS = {11: 5342, 13: 3292, 17: 0}


def log_interval(u, v, m=16):
    """Enclose log(u/v) using twice the atanh series."""
    if not u >= v > 0:
        raise ValueError((u, v))
    x = Fraction(u-v, u+v)
    lo = 2 * sum(x**(2*j+1)/(2*j+1) for j in range(m))
    return lo, lo + 2*x**(2*m+1)/((2*m+1)*(1-x*x))


def certified_floors(n):
    # Enclose n^2*(1+1/n)^i with directed integer rounding at scale 2^96.
    unit = 2**96
    lo = hi = n*n*unit
    entries = []
    for i in range(n+1):
        if lo//unit != hi//unit:
            raise ArithmeticError(i)
        entries.append(lo//unit)
        lo = lo*(n+1)//n
        hi = (hi*(n+1)+n-1)//n
    return entries


def main():
    a, b = log_interval(N+1, N)
    for p, d in SHIFTS.items():
        lo, hi = log_interval(17, p)
        if max(d-lo/b, hi/a-d) >= Fraction(1, 100):
            raise AssertionError((p, d))
    X = certified_floors(N)
    gaps = [X[i+2]-X[i] for i in range(0, N-1, 2)]
    if gaps[0] < 1 or any(x >= y for x, y in zip(gaps, gaps[1:])):
        raise AssertionError("gaps")
    counts = Counter()
    for z in range(17, N+1, 2):
        starts = {p: z-p+d for p, d in SHIFTS.items()}
        if any(i < 0 or i+2*p > N for p, i in starts.items()):
            continue
        values = [X[i+2*p] - X[i] for p, i in starts.items()]
        counts[len(set(values))] += 1
        if z == 21:
            if values != [417911]*3:
                raise AssertionError(values)
            print("starts", list(starts.values()), "differences", values)
    print("distinct values per triple and frequency", sorted(counts.items()))


if __name__ == "__main__":
    main()
