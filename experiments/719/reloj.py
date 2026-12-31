"""Upper rectangles for the time to reach the claimed coverage, notes/719/reloj.md."""
from fractions import Fraction as F
from math import comb, factorial


def cost(k):
    if k == 4:
        return F(4, 9)
    if k == 5:
        return F(11, 27)
    return min(F(98, 243), F(1, 3) + F(2, 3)**(k-1))


def power_lower(s, q, scale):
    # Return a lower multiple of 1/scale for s**((q-1)/q).
    if q is None:
        return int(s*scale)
    a, b = 0, scale
    y = scale**q * s.numerator**(q-1) // s.denominator**(q-1)
    while a+1 < b:
        c = (a+b)//2
        if c**q <= y:
            a = c
        else:
            b = c
    return a


def time_bound(k, q, steps=256, scale=10**6):
    cap = F(k, k-1)*cost(k)
    if q is not None:
        cap = min(cap, F(2*q*((k+2)//2), (k+1)*(k-1)))
    target = cap + F(1, 1000)
    C = k*(k+1)//2
    total = 0
    for i in range(steps):
        s = 1-target*F(steps-i, steps)
        w = power_lower(s, q, scale)
        den = sum((-1)**(j+1)*comb(k+1, j)*scale**comb(k+1-j, 2)
                  * w**(C-comb(k+1-j, 2)) for j in range(1, k+2))
        if den <= 0:
            raise ValueError((k, q, s))
        total += (scale**(C+1) + den-1)//den
    return F(total*(k+1), 2*steps*scale)*target


def main():
    for k in range(4,11):
        b = time_bound(k, None)
        U = (b.numerator+b.denominator-1)//b.denominator
        # For q >= U use v >= s.
        bound = max([b/U]+[time_bound(k,q)/q for q in range(2,U)])
        if not bound < 1:
            raise ValueError(k)
        d = k*(k+1)//2
        h = 3*U*d
        if 10**6 * U * (d*U)**h >= factorial(h+1):
            raise ValueError(h)
        print(k, U, h, "time ratio below", int(1000*bound)+1, "per thousand")


if __name__ == "__main__":
    main()
