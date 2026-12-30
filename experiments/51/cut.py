"""Exact rational margins and small exchanges. No claim of effective thresholds."""
from fractions import Fraction as Q
from math import prod


def check(x):
    if not x:
        raise ArithmeticError("failed certificate")


def log_bounds(x):
    # log x = 2 atanh((x-1)/(x+1)), here x > 1
    check(x > 1)
    r = (x - 1) / (x + 1)
    m = 16
    s = 2 * sum(r**(2*j + 1) / (2*j+1) for j in range(m))
    return s, s + 2*r**(2*m+1) / ((2*m+1)*(1-r*r))


def margins():
    top = 0
    for v, w, c, limit in [(4998, 2897, '1', '.5454'), (5001, 4998, '5', '.000601'),
                            (5498, 5001, '2.85', '.0948'), (5800, 5498, '3.18', '.0535')]:
        check(log_bounds(Q(v, w))[1] < Q(limit))
        top += Q(c) * Q(limit)
    check(top < Q('.989'))
    check(log_bounds(Q(1000,497))[1] < Q('.71'))
    check(Q(14, 1)/(12-13*Q('.581')) < Q('3.15'))
    check(log_bounds(Q(47647,28960))[0] > Q('.497'))
    check(log_bounds(Q(47651,28960))[1] < Q('.4981'))
    k = Q(1, 100000)
    check(1-2*log_bounds(1+2*k*k)[1]/log_bounds(1+k)[0] > Q('.9999'))
    interior = Q('.9999')*(2*Q('.5019')-Q('.503')*(1+Q(1, 10000)))
    check(interior - Q('.4981') > Q('.0025'))
    check(log_bounds(Q(3,2))[0]*40 > 16 and log_bounds(Q(2))[1]*40 < 28)
    check(12*Q('.04702')+7*Q('.47651') < 4)
    check(20*Q('.04702')+19*Q('.47651') < 10)
    print("window <=",top,"outer margin >=",interior-Q('.4981'))


def factors(n):
    d = 2
    while d*d <= n:
        while n % d == 0:
            yield d
            n //= d
        d += 1
    if n > 1:
        yield n


def prime(n):
    return n > 1 and next(factors(n)) == n


def number(E):
    return prod(p**e for p, e in E.items())


def totient(E):
    return prod(p**(e-1)*(p-1) for p, e in E.items())


def exchange(y, Y, z, e, force_large=False):
    # Finite model only. z and e are free and much larger than their
    # asymptotic proportions would suggest at these y.
    old = {p: 1 if p <= Y else 2+p%3 for p in range(2,y+1) if prime(p)}
    out = old.copy()
    del out[2]
    porters = [p for p in old if Y//2 < p <= Y and p % 4 == 3]
    taken = set()
    small = [p for p in old if 2 < p <= z]
    supplied = []
    for p in small:
        b = p-1
        for n in range(1, y):
            q = 1 + (2**e)*b*n
            if q <= y or q in out or not prime(q):
                continue
            fs = list(factors(n))
            if len(fs) > e:
                continue
            large = [r for r in fs if r > Y]
            if force_large and not large:
                continue
            if len(large) != len(set(large)) or taken.intersection(large):
                continue
            sig = [r for r in fs if 2 < r <= Y]
            if not sig:
                continue
            sig.extend([1]*(e+fs.count(2)-len(sig)))
            ps = {}
            for s in sig:
                for P in porters:
                    c, rem = divmod(P-1,2*s)
                    if rem == 0 and P in out and P not in ps and all(j>z for j in factors(c)):
                        ps[P] = c
                        break
            if len(ps) != len(sig):
                continue
            check(b*prod(large)*prod(P-1 for P in ps) == (q-1)*prod(ps.values()))
            del out[p]
            for P, c in ps.items():
                del out[P]
                for r in factors(c):
                    out[r] += 1
            for r in large:
                taken.add(r)
                out[r] -= 1
            out[q] = 1
            supplied.append((p,q,n,len(ps)))
            break
    check(len(supplied) == len(small))
    check(all(f>0 for f in out.values()) and all(prime(r) for r in out))
    check(totient(out) == totient(old))
    check(number(out) < number(old))
    print(y, Y, z, e, supplied, "totient preserved, smaller witness")


if __name__ == "__main__":
    margins()
    for Y in (3000, 5000, 10000):
        exchange(10000, Y, 7, 5)
    exchange(10000, 1800, 7, 4, True)
