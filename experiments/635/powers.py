"""Exact finite tests of arithmetic restrictions, not a large-N argument."""
from math import gcd, isqrt


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))


def ratios():
    trials = hits = 0
    for a in range(4, 33):
        for f in range(a+1, 2*a):
            A, D = 1 << a, 1 << f
            h = gcd(a, f)
            for sign in (-1, 1):
                g = gcd(A-1, D+sign)
                assert g <= (1 << h)+1
                trials += 1
                if f >= 4*h:
                    continue
                assert (a, f) == (2*h, 3*h)
                x = 1 << h
                assert g == x+sign
                p = (D+sign)//g
                assert p == x*x-sign*x+1
                if prime(p):
                    assert (A-1)*(p*p) % (D+sign) == 0
                    hits += 1
    print("coefficient pairs with sign", trials, "prime quotient in critical ratio", hits)


def transfers():
    cases = 0
    for j in range(4, 65):
        i = (2*j)//3
        assert 2*i >= j and 3*i <= 2*j
        if j >= 7:
            assert 9*(j-i-2) >= j
        for p in range(3, 52, 2):
            if not prime(p):
                continue
            A = 1 << (2*j*(p+1)).bit_length()
            y = A*p**j
            for k in range(i+1, j+1):
                for sign in (-1, 1):
                    v = y-p**k+sign*p**i
                    assert v % p**i == 0 and v % p**(i+1) != 0
                    assert v & -v <= 2*j*(p+1)
                    cases += 1
    print("lower-step transfers", cases)


def repunits():
    trials = 0
    for a in range(3, 26):
        A = 1 << a
        for r in range(2, 36):
            if not prime(r):
                continue
            R = (A**r-1)//(A-1)
            for h in range(2, a+1):
                if a % h == 0 and prime(h) and h != r:
                    u = 1 << (a//h)
                    factor = (u**r-1)//(u-1)
                    assert 1 < factor < R and R % factor == 0
                    trials += 1
    print("proper repunit factors", trials)


if __name__ == "__main__":
    ratios()
    transfers()
    repunits()
