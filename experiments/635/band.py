"""Tests the reservation signs and exact arithmetic, not the asymptotic claim."""
from math import gcd, isqrt


def primes_to(n):
    sieve = [True]*(n+1)
    sieve[0] = sieve[1] = False
    for p in range(2, isqrt(n)+1):
        if sieve[p]:
            for i in range(p*p, n+1, p):
                sieve[i] = False
    return [p for p in range(3, n+1, 2) if sieve[p]]


def signs():
    one = two = hits = 0
    # Work in the units of the prime power r. Only arithmetic at one
    # coefficient is tested. Other hypotheses of the proof are not imposed.
    primes = set(primes_to(50000))
    for f in range(2, 8):
        F = 1 << f
        for b in range(3, 375, 2):
            n = b*F
            h = next((a for a in range(3, isqrt(b)+1, 2) if b % a == 0), b)
            for m in range(1, 92, 2):
                lost = sum(z % m == 0 and z//m in primes
                           for z in (n-1, n+1))
                if not lost:
                    continue
                assert gcd(m, n) == 1
                if lost == 2:
                    assert m == 1 and b % 3 == 0 and h == 3
                    two += 1
                else:
                    one += 1
                if h < b:
                    free = sum(z % m != 0 or z//m not in primes
                               for z in (n-h, n+h))
                    assert free >= lost
                    hits += 1
    print("one loss", one, "two losses", two, "composite checks", hits)


def fifth():
    hits = 0
    largest = 0
    for a in range(3, 144):
        A = 1 << a
        mvals = [1, A-1]
        mvals.extend((1 << i)-1 for i in range(2, a) if a % i == 0)
        for m in mvals:
            p = (A-1)//m
            for F in (A, 2*A, 4*A, 8*A, 16*A, 256*A):
                u = pow(p, 4, F)
                for signed in (u, u-F):
                    if abs(signed)*m**4 + 1 >= A:
                        continue
                    assert signed == m == 1 and F <= 4*A
                    largest = max(largest, F//A)
                    hits += 1
    print("collapsed residues", hits, "largest ratio", largest)


if __name__ == "__main__":
    signs()
    fifth()
