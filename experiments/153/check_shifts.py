"""Small independent checks of the two counting steps preceding the thresholds."""
from itertools import product
from collections import Counter
from math import prod

def plus(A,B):
    return {a+b for a in A for b in B}

def sets(n):
    for bits in range(1,1<<n):
        yield [i for i in range(n) if bits>>i & 1]

def boxes():
    axes=[(v,m,j) for v in range(-2,3) for m in range(1,5) for j in range(1,m+1)]
    count=dup=0
    for ax in product(axes,repeat=2):
        G=H=X=B={0}
        for v,m,j in ax:
            G=plus(G,[i*v for i in range(m)])
            H=plus(H,[i*v for i in range(j)])
            X=plus(X,[i*v*j for i in range((2*m+j-1)//j)])
            B=plus(B,[i*v for i in range(m+j-1)])
        count+=1
        dup+=len(G)<prod(m for v,m,j in ax)
        assert plus(G,H)==B
        assert plus(G,G)<=plus(X,H)
    return count,dup

def shifts():
    count=cuts=0
    for A in sets(9):
        if min(A):continue
        n=len(A)
        if 2*len(plus(A,A))!=n*(n+1):continue
        for H in sets(6):
            count+=1
            h=len(H)
            f=Counter(x+i for x in A for i in H)
            assert sum(y*y for y in f.values())<=n*h+sum(abs(i-j)<=max(A) for i in H for j in H)
            for L in range(1,10):
                cuts+=1
                r=sum(x<L for x in A)
                width=max(H)-min(H)+1
                J=sum(x<min(H)+L+width for x in f)
                assert 2*h*(n*n*h+n*r*h)<=n*n*(n*h+h*h)+len(f)*h*h+3*J*h*h
    return count,cuts

if __name__=='__main__':
    print('boxes, noninjective',*boxes())
    print('pairs of sets, cutoffs',*shifts())
