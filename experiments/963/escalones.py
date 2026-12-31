"""Exact finite rational sums for escalones section 5."""
from fractions import Fraction as F


def budget(u):
    total = F(0)
    for k in range(2, 4096):
        w = max(k/(2*u-1), (k+1)/(2*u))
        j = max(1, int(w).bit_length()-1)
        total += (j-1+w/2**j) / (k*(k-1))
    return total + F(51,100)*F(28 if u>=1 else 30,4096)


for size, ceiling in [(F(1), F(25,14)), (F(13,8), F(1)), (F(15,16), F(2))]:
    bound = budget(size)
    if bound >= ceiling:
        raise ArithmeticError(size)
    print(size, int(10**7*bound)+1, "/ 10^7,", ceiling)
