"""Verify finite exclusions for the perfect variant of 810, using integers."""
from math import comb, perm
from fractions import Fraction


def certificate(d, l, k):
    """Compare ordered samples against competing columns after sign choice."""
    assert d % 4 == l % 2 == 0 and 0 < l < d//4 and 0 < k <= d
    a = [comb(d//2, s) for s in range(k+1)]

    def q(r):
        plus = [comb(d//2-r, i) for i in range(k//2+1)]
        return sum(comb(r, j)*sum(plus[i]*a[k-i-j]*(1 if i == j else 2)
                                  for i in range(min(j, k-j)+1))
                   for j in range(min(r, k)+1))

    v = [q(i)+q(l-i) for i in range(l//2+1)]
    slope = max(Fraction(v[i]-v[-1], (l-2*i)**2) for i in range(l//2))
    error = ((d-1)*v[-1] + l*(d-l)*slope) / (2*comb(d, k))
    error += Fraction(sum(comb(l,j)*comb(d-l,k-j) for j in range(k//2+1,k+1)), comb(d,k))
    records = perm(d,k) * 2**(k-1)
    return records < comb(d,l)*(1-error/Fraction(d//4-l, d))


def main():
    l, k = 58, 27
    for d in range(696, 4096, 4):
        if not certificate(d,l,k):
            raise ArithmeticError(d)
    print("verified", len(range(696, 4096, 4)))


if __name__ == "__main__":
    main()
