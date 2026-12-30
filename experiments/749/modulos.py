"""Exact checks of both finite bounds for the residue-class tests in problem 749."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import isqrt


def check(A, N):
    M = len(A)
    sums = Counter(a+b for a in A for b in A)
    g = max(sums.values())
    D = Counter(a-b for a in A for b in A if a > b)
    f = sorted(D.values(), reverse=True) + [0]*(N-len(D))
    if sum(x*x for x in sums.values()) != M*M+2*sum(t*t for t in f):
        raise AssertionError("energy")
    V = [len({a % q for a in A}) for q in range(1, N+1)]
    lhs = [Fraction(0), Fraction(0)]
    k = M
    for m in range(N, 0, -1):
        k = min(k, V[m-1])
        for b in (0, 1):
            cut = max(0, Fraction(M,k)-1-Fraction(2*b*N,m*M))
            total = sum(max(0,v-b) for v in f[:N//m])
            if M*cut > 2*total:
                raise AssertionError((A,m,b,k,cut,total))
            lhs[b] += cut**2
    for b in (0, 1):
        if lhs[b] > 8*(g-1-b+Fraction(b,M))*N:
            raise AssertionError((A,b,lhs[b]))
    return M, g, lhs


def main():
    count = 0
    for N in range(1, 10):
        for mask in range(1, 1 << (N+1)):
            check([i for i in range(N+1) if (mask >> i) & 1], N)
            count += 1
    print("nonempty subsets checked", count)
    # A full half-digit product. Its actual cap grows quickly.
    for j in range(2, 6):
        A = [sum(d*4**i for i,d in enumerate(v)) for v in product(range(2), repeat=j)]
        M, g, lhs = check(A, 4**j-1)
        if M != 2**j or g != M or any(
            len({x % (4**i) for x in A}) != isqrt(4**i) for i in range(1,j+1)
        ):
            raise AssertionError((A,g))
        print(j, M, g, lhs[0])


if __name__ == "__main__":
    main()
