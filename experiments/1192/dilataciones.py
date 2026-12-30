"""Exact image sizes for three scalar copies of the odd moment curve."""
from fractions import Fraction as F
from math import factorial
from itertools import combinations


def main_term(weights, p):
    a, b, c = weights
    labels = [min(t % p, -t % p) for t in weights]
    size = len(set(labels))
    if size == 1:
        return F(5, 6)
    if size == 2:
        same = next(t for t in labels if labels.count(t) == 2)
        other = next(t for t in labels if t != same)
        d = 5 if (other**2-4*same**2) % p == 0 else 6
        z = F(1, 2)
    else:
        d = 13 if any((a+i*b+j*c) % p == 0 for i in (-1, 1) for j in (-1, 1)) else 15
        z = F(1)
    return sum((-z)**j / factorial(j) for j in range(d+1))


def missing(weights, p):
    # Scaling t multiplies all three moments by powers of the same scalar.
    a, b, c = weights
    inv = pow(c, -1, p)
    table = [tuple(pow(t, j, p) for j in (1, 3, 5)) for t in range(p)]
    total = 0
    for s in (0, 1):
        seen = bytearray(p*p)
        for x, x3, x5 in table:
            for y, y3, y5 in table:
                z, z3, z5 = table[((s-a*x-b*y)*inv) % p]
                u = (a*x3+b*y3+c*z3) % p
                v = (a*x5+b*y5+c*z5) % p
                seen[p*u+v] = 1
        total += (p-1 if s else 1)*seen.count(0)
    return F(total, p**3)


def labels_test(p):
    # All triples of distinct nonzero weights modulo sign.
    for a, b, c in combinations(range(1,(p+1)//2), 3):
        lab = [tuple(sorted((x*x % p, (y+i*z)**2 % p)))
               for x,y,z in ((a,b,c),(b,c,a),(c,a,b)) for i in (-1,1)]
        assert len(set(lab)) == 6
        S = sum(x+y for x,y in lab) % p
        T = sum(x*y for x,y in lab) % p
        U = sum(x**3+y**3 for x,y in lab) % p
        assert S == 6*(a*a+b*b+c*c) % p
        assert T == 4*((a*b)**2+(a*c)**2+(b*c)**2) % p
        assert (S**3+18*S*T-36*U) % p == 2592*(a*b*c)**2 % p


if __name__ == "__main__":
    labels_test(331)
    for p in (331, 503):
        for weights in ((1,1,1),(1,1,2),(1,1,3),(1,2,3),(1,2,4)):
            density = missing(weights,p)
            print(p,weights,density,"%.8f %.8f" % (density,main_term(weights,p)))
