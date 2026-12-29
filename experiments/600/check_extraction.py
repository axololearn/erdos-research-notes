"""Independent finite checks for notes/600/extraccion.md.

Only the integer inequalities implement the asymptotic parameters. Graph examples
use much smaller copy counts to test the combinatorics, not the limit.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb

if not __debug__:
    raise RuntimeError('Assertions must be enabled')

def size_bounds():
    F = Fraction
    assert F(126,100)**3 > 2 and F(102,100)**500 > 200
    a = F(3,2)*F(126,100)*F(101,100)*F(102,100)/2
    assert 2*301*a**300 < 1 and F(302,301)*a < 1
    for m in (300,303,603,1209,3003,6003):
        words = 1<<(m-1)
        groups = (m+1)*sum(comb(m,j)*(1<<j) for j in range(m//500+1))
        bound = sum(comb(m,i) for i in range(m//3))
        assert groups*bound < words
        b = 1<<(2*m)
        N = b<<m
        assert b*b*8000 > 2*N*m
        r0 = 1<<(8*m)
        assert (1+2*m)*N<=r0 and m*N*N<=r0
        assert 2*(r0-N)*(3*r0-2*m)>=2*r0*r0
    print('Integer and rational bounds checked, including m=300')

def words(p):
    m = 3*p
    families = defaultdict(list)
    for x in range(1<<m):
        families[x.bit_count()].append(x)
    count = 0
    for w,wordset in families.items():
        for x,y in product(wordset,repeat=2):
            d = (x^y).bit_count()
            assert 2*(w-(x&y).bit_count()) == d
            f = (1-pow(w-(x&y).bit_count(),p-1,p))%p
            assert f == int(d==0 or d==2*p)
            if d == 2*p:
                complement = ((1<<m)-1)^y
                same = ((1<<m)-1)^(x^complement)
                assert same.bit_count()==2*p and same==(x^y)
                for bit in range(m):
                    if not (x^y)&(1<<bit):
                        assert not same&(1<<bit)
            count += 1
    print('p, equal-weight ordered pairs checked:',p,count)

def small(r):
    m,p,b,k = 6,2,2,2
    t = 2*p
    u,s = divmod(r,t)
    n = b*(1<<m)
    g = defaultdict(set)
    expected, owners = {}, {}
    def edge(x,y,value,copy):
        assert y not in g[x] and x not in g[y]
        g[x].add(y)
        g[y].add(x)
        expected[x,y]=value
        owners[frozenset((x,y))]=copy
    for copy in range(k):
        for side,x,i in product('AB',range(1<<m),range(b)):
            v = (side,copy,x,i)
            for j in range(m):
                for h in range(u):
                    edge(v,('W',j,(x>>j)&1,h),b*comb(m-1,t-1),copy)
        for x,y,i,j in product(range(1<<m),range(1<<m),range(b),range(b)):
            if (x^y).bit_count()!=m-t:
                continue
            a = ('A',copy,x,i)
            c = ('B',copy,y,j)
            edge(a,c,r,copy)
            for h in range(s):
                z = ('P',x,y,i,j,h)
                edge(a,z,1,copy)
                edge(c,z,1,copy)
    centers = n*b*comb(m,t)
    assert len(g)==2*k*n+2*m*u+s*centers
    assert len(expected)==k*(2*n*m*u+(1+2*s)*centers)
    for (x,y),predicted in expected.items():
        witnesses = g[x]&g[y]
        assert len(witnesses)==predicted and 1<=predicted<=r
        for z in witnesses:
            assert owners[frozenset((x,z))]==owners[frozenset((x,y))]==owners[frozenset((y,z))]
    print('r, remainder, vertices, edges, books:',r,s,len(g),len(expected),sorted(Counter(expected.values()).items()))

if __name__ == '__main__':
    size_bounds()
    for p in (2,3):
        words(p)
    for r in range(20,24):
        small(r)
