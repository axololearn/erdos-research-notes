"""Determinant and row divisibility in deliberately constructed disjoint blocks.
No equality of the two lcms is imposed or inferred.
"""
from math import factorial, gcd, isqrt, prod


def determinant(mat):
    b = [list(row) for row in mat]
    n = len(b)
    sign, old = 1, 1
    for j in range(n-1):
        if not b[j][j]:
            i = next((i for i in range(j+1,n) if b[i][j]),n)
            if i == n:
                return 0
            b[j],b[i] = b[i],b[j]
            sign *= -1
        for i in range(j+1,n):
            for h in range(j+1,n):
                t = b[j][j]*b[i][h]-b[j][h]*b[i][j]
                assert t % old == 0
                b[i][h] = t//old
        old = b[j][j]
    return sign*b[n-1][n-1]


def primes(k):
    x = k
    while True:
        x += 1
        if all(x % y for y in range(2,isqrt(x)+1)):
            yield x


def inject(d):
    k = d+4
    nodes = [(i,j) for i in range(1,d+1) for j in range(1,d+2-i)]
    basis = [(i-1,j-1) for i,j in nodes]
    r = len(nodes)
    assert r == d*(d+1)//2
    n,m,mod = 0,0,1
    for (i,j),p in zip(nodes,primes(k)):
        n += mod*((-i-n)*pow(mod,-1,p)%p)
        m += mod*((-j-m)*pow(mod,-1,p)%p)
        mod *= p
    m += 2*mod
    assert n+k <= m
    def rough(t):
        for q in range(2,k+1):
            while t%q == 0:
                t //= q
        return t
    g = [rough(gcd(n+i,m+j)) for i,j in nodes]
    assert all(b > k for b in g)
    assert prod(g)%mod == 0
    cols = basis+[(d,0)]
    mat = [[x**a*y**b for a,b in cols] for x,y in nodes+[(-n,-m)]]
    base = determinant([row[:-1] for row in mat[:-1]])
    det = determinant(mat)
    assert det == base*prod(-n-i for i in range(1,d+1)) != 0
    reduced = []
    for row,b in zip(mat,g):
        assert all((u-v)%b == 0 for u,v in zip(row,mat[-1]))
        reduced.append([(u-v)//b for u,v in zip(row,mat[-1])])
    assert det == prod(g)*determinant(reduced+[mat[-1]])
    assert abs(det) <= factorial(r+1)*k**(r*d)*(m+k)**d
    print("d",d,"r",r,"prime product",mod,"abs(det) bits",abs(det).bit_length())


if __name__ == "__main__":
    for d in (2,3,5,7,9):
        inject(d)
