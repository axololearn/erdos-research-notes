"""Truncation of a fractional power of a rising factorial, exact arithmetic."""
from fractions import Fraction as F
from math import factorial, prod, gcd


def truncate(k, d):
    j = k // d
    p = [1] + [0]*j
    for i in range(1, k+1):
        for e in range(j, 0, -1):
            p[e] += i*p[e-1]
    # For X(z)^d = P(z), solve d*P*X' = P'*X from the constant term on.
    q = [F(1)]
    for i in range(1, j+1):
        t = sum(((d+1)*r-d*i)*p[r]*q[i-r] for r in range(1, i+1))
        q.append(t / (d*i))
    bad = factorial(j)
    coprime = bad
    while (g := gcd(coprime, d)) > 1:
        coprime //= g
    D = d**j * (bad // coprime)
    assert D <= d**(2*j)
    h = j//2
    fact = coprime = factorial(h)
    while (g := gcd(coprime, d)) > 1:
        coprime //= g
    D2 = (1 if k % 2 else 2**j) * d**h * (fact // coprime)
    assert D2 <= (2*d)**j
    factors = [p for p in range(2, d+1) if d % p == 0 and
               all(p % a for a in range(2, p))]
    D3 = prod(p**(j*p//(p-1)**2) for p in factors)
    assert all(gcd(D, D2, D3) % u.denominator == 0 for u in q)
    return q


def one(k, d, q, x):
    j = k // d
    P = prod(range(x+1, x+k+1))
    Q = T = F(0)
    for u in q:
        T = T*x + Q
        Q = Q*x + u
    assert Q > 0 and Q**d > P
    D = sum(F(1, x+i) for i in range(1, k+1)) / d
    assert T <= 0 or T**d < D**d * P
    # A rational lower bound on the constant in the remainder estimate.
    a, b = 0, k**j
    z = factorial(k-1)
    while b-a > 1:
        m = (a+b)//2
        if m**d <= z:
            a = m
        else:
            b = m
    s = 2 - j % 2
    R = Q - F(d*k**(s-1)*a, (x+1)**s)
    assert R <= 0 or R**d <= P


def main():
    total = 0
    for k in range(2, 71):
        for d in range(2, k+1):
            if k % d:
                continue
            q = truncate(k, d)
            total += 1
            for x in (0, 1, k-1, k*k, 2**32):
                one(k, d, q, x)
    print(total, "polynomial parts and denominator bounds checked")
    print(5*total, "exact tests of strict sign, first derivative and upper bound")


if __name__ == "__main__":
    main()
