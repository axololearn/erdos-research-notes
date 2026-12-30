"""Rational enclosure for the exponent from signed reciprocal alphabets."""
from fractions import Fraction as F
from math import gcd

s = {0}
l = 1
upper = F(1)
for k in range(1, 16):
    m = l * (k // gcd(l, k))
    s = {x * (m // l) + z * (m // k) for x in s for z in (-1, 0, 1)}
    l = m
    upper -= F(1, k * (k + 1) * len(s))
    lower = upper - F(1, (k + 1) * len(s))
    print(k, len(s), lower, upper)
if not (lower > F(803989, 10**6) and upper < F(803990, 10**6)):
    raise ArithmeticError("enclosure")
