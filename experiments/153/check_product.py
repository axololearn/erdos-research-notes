"""Exact finite checks for product heights. No inference about limits is drawn."""
from collections import Counter
from itertools import product
from random import Random

if not __debug__:
    raise RuntimeError("Assertions are required")

def shift(z,k,v):
    return tuple(x+k*y for x,y in zip(z,v))

def step(z,u,v):
    return (shift(z,u,v),shift(z,-u,v))

def difference(F,ab):
    return tuple(x-y for x,y in zip(F(ab[0]),F(ab[1])))

def test_dilations(p):
    def labels(z):
        x,y=z
        return x*x%p, y*y%p, x*y%p, x*y//p, (x*y+5)//7
    def colors(z):
        x,y=z
        return tuple(2*a//p for a in labels(z)[:3])+(2*((x*y+5)%7)//7,)
    r,s=2,3
    found=0
    for z in product(range(p),repeat=2):
        x=tuple(r*t%p for t in z)
        y=tuple(s*t%p for t in z)
        # Error vector s e_r - r e_s
        a,b=(s*(r*t//p)-r*(s*t//p) for t in z)
        if a==b==0:continue
        v=(a,-b)
        A=step(x,r*s*s,v)
        B=step(y,s*r*r,v)
        if any(not 0<=i<p for pt in A+B for i in pt):continue
        if colors(A[0])!=colors(A[1]) or colors(B[0])!=colors(B[1]):continue
        assert A!=B and A[0]!=A[1] and B[0]!=B[1]
        assert difference(labels,A)==difference(labels,B)
        found+=1
    return found

def test_direction(p):
    def labels(z):
        x,y=z
        return (x*x+y)%p,(y*y+x)%p,(x*y)%p,(x*y+3*x+5*y-13)//p
    def colors(z):
        x,y=z
        return tuple(2*a//p for a in labels(z)[:3])+(4*((x*y+3*x+5*y-13)%p)//p,)
    r,s=2,3
    v=(1,-1)
    found=0
    for x in product(range(p),repeat=2):
        y=tuple((s*t+(r-s)*pow(2,-1,p))*pow(r,-1,p)%p for t in x)
        if s*(x[1]-x[0])!=r*(y[1]-y[0]):continue
        A=step(x,s*s,v)
        B=step(y,s*r,v)
        if any(not 0<=i<p for pt in A+B for i in pt): continue
        if colors(A[0])!=colors(A[1]) or colors(B[0])!=colors(B[1]):continue
        assert A!=B and A[0]!=A[1] and B[0]!=B[1]
        assert difference(labels,A)==difference(labels,B)
        found+=1
    return found

def test_product(p):
    pairs=Counter()
    for x,y in product(range(p),repeat=2):
        labels=((x*x+y)%p,(y*y+3*x)%p,(2*x*y+3*x-5*y)%p)
        # One rational linear combination has leading term xy.
        G=2*x*y+3*x-5*y
        assert (2*x-5)*(2*y+3)==2*G-15
        high=(x*y+7*x-11*y+101)//p
        val=(G,high)
        assert G%p==labels[2]
        pairs[val]+=1
    assert sum(n*n for n in pairs.values())*len(pairs)>=p**4
    return len(pairs)

def probe(p):
    rng=Random(p)
    def occupied(a,b):
        return len({(x*y//p,((x+a)*(y+b))%p) for x,y in product(range(p),repeat=2)})
    return occupied(0,0),occupied(1,1),occupied(rng.randrange(p),rng.randrange(p))

if __name__=='__main__':
    d=test_dilations(257)
    e=test_direction(257)
    print('matched pairs at p=257, dilations and direction',d,e)
    assert min(d,e)>0
    for p in (31,61,127,257,509):
        print('p, p^2, product classes, supports of three projections:',p,p*p,test_product(p),*probe(p))
