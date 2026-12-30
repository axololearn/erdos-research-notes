"""Exact local reductions and truncated expansions on product curves.
The sampled points satisfy the product relation by design, not the LCM equality.
"""
from fractions import Fraction
from math import prod, comb, gcd


def poly(k, omit=0):
    c = [1]
    for r in range(1, k+1):
        if r != omit:
            c = [r*x+y for x,y in zip(c+[0], [0]+c)]
    return c


def multiply(A,B):
    out = [0]*(len(A)+len(B)-1)
    for i,x in enumerate(A):
        for j,y in enumerate(B):
            out[i+j] += x*y
    return out


def shift(c,i,h):
    return sum(c[t]*comb(t,h)*(-i)**(t-h) for t in range(h,len(c)))


def evaluate(c,w):
    return sum(a*w**v for v,a in enumerate(c))


def reduce_poly(k,j,d,a,b):
    # (a Q_j)^d as a polynomial in W, reduced by F.
    p = poly(k)
    c = [a**d]
    for _ in range(d):
        c = multiply(c,poly(k,j))
    xdeg = (k-1)*d
    M = [[t]+[0]*xdeg for t in c]   # M[v][e] is for W^v Z^e
    for v in range(xdeg,k-1,-1):
        for e in range(xdeg+1-v):
            t = M[v][e]
            if not t:
                continue
            assert t % a == 0
            for l in range(k):
                M[v-k+l][e] -= t*p[l]
            for l in range(k+1):
                M[v-k][e+l] += t//a*b*p[l]
    return M[:k]


def example(k,n,m):
    p = poly(k)
    A = evaluate(p,n)
    B = evaluate(p,m)
    a,b = A//gcd(A,B),B//gcd(A,B)
    assert a*B == b*A
    assert 0 < a < b <= k**k
    count,nontrivial,terms = 0,0,0
    for j in range(1,k+1):
        q = poly(k,j)
        for d in (1,2,3,4):
            M = reduce_poly(k,j,d,a,b)
            for i in range(1,k+1):
                # H[z][v] is for (Z+i)^z W^v.
                H = [[shift(row,i,z) for row in M] for z in range(d)]
                assert sum(abs(t) for row in H for t in row) <= k**(8*k*d)
                for h in range(1,k+1):
                    assert evaluate(H[0],-h) == (a*evaluate(q,-h))**d
                t = sum(Fraction(evaluate(row,m),(n+i)**(d-z)) for z,row in enumerate(H))
                assert (t-Fraction(a*evaluate(q,m),n+i)**d).denominator == 1
                assert gcd(n+i,m+j)**d % t.denominator == 0
                count += 1
                nontrivial += t.denominator>1
                # Laurent coefficients checked by multiplying by (1+i/Z)^d.
                for v in range(k):
                    c = [0]
                    for h in range(1,2*k+1):
                        c.append(sum(H[d-u][v]*comb(h-1,u-1)*(-i)**(h-u)
                                     for u in range(1,min(d,h)+1)))
                        assert abs(c[h]) <= k**(8*k*d+2*h)
                    check = multiply(c,[comb(d,z)*i**z for z in range(d+1)])
                    expected = [0]*(2*k+1)
                    for u in range(1,d+1):
                        for l in range(d-u+1):
                            expected[u+l] += H[d-u][v]*comb(d-u,l)*i**l
                    assert check[:2*k+1] == expected
                    terms += 2*k
    print(k,n,m,"local fractions",count,"nonintegral",nontrivial,"terms",terms)


if __name__ == "__main__":
    for k in range(5,10):
        example(k,0,k)
        example(k,k,2*k)
