"""Finite tests of the two profile transformations, independent of any LP solver.
Run with Python >=3.10 and assertions enabled.
"""
from itertools import combinations, product, permutations
from functools import lru_cache
from random import Random

def spectra(r):
    """Maximal families of column masks whose pairwise unions never fill all rows."""
    full=(1<<r)-1
    def rec(chosen):
        for m in range(full+1):
            if m in chosen or full^m in chosen:
                continue
            for x in (m, full^m):
                if x != full and all(y|x != full for y in chosen):
                    yield from rec(chosen|{x})
            return
        assert len(chosen)==1<<(r-1)
        assert all(m&x in chosen for x in chosen for m in range(full+1))
        yield tuple(sorted(x for x in chosen if all(x==y or x&y!=x for y in chosen)))
    yield from rec(frozenset({0}))

def permute(m,p):
    return sum(1<<x for j,x in enumerate(p) if m>>j&1)

def enough_function(masks,r):
    """By peeling one column, minimize the number of columns covering demands."""
    allbits=(1<<r)-1
    cover=0
    for m in masks:cover|=m
    @lru_cache(maxsize=None)
    def need(a):
        if not any(a):return 0
        i=max(range(r),key=a.__getitem__)
        if not cover>>i&1:return 10**8
        return 1+min(need(tuple(max(0,v-(m>>j&1)) for j,v in enumerate(a)))
                     for m in masks if m>>i&1)
    return need

def block_tests(r):
    perms=list(permutations(range(r)))
    allsets=list(spectra(r))
    types={min(tuple(sorted(permute(m,p) for m in a)) for p in perms) for a in allsets}
    cases=0
    for masks in sorted(types):
        # Omit dictator ideals when they cannot support all r nonempty rows.
        if any(not any(m>>j&1 for m in masks) for j in range(r)):continue
        need=enough_function(masks,r)
        for n in range(1,5 if r<=4 else 4):
            for a in product(range(n+1),repeat=r):
                if need(a)<=n:continue
                for l in (1,2):
                    d=tuple(l*(j+r-2) if j else 0 for j in a)
                    assert need(d)>l*(n+r-1)
                    cases+=1
        for a in product(range(4),repeat=r):
            h=need(a)
            n=h-1
            if n-max(a)<r:continue
            for l in (2,3):
                assert need(tuple(l*x for x in a))>l*(n-r+1)
                cases+=1
        need.cache_clear()
    print('r',r,'maximal masks',len(allsets),'orbits',len(types),'infeasibility tests',cases)

def tau(n,profiles):
    costs=[{0}|{cap-a[i]+1 for a in profiles if a[i]} for i,cap in enumerate(n)]
    return min(sum(x) for x in product(*costs)
               if all(any(u and z>cap-u for z,cap,u in zip(x,n,a)) for a in profiles))

def price_tests():
    rng=Random(644)
    count=0
    for r in (3,4,5,7,8,11):
        for _ in range(60):
            b=r+rng.randrange(9)
            d=rng.randrange(1,5)
            first=[bool(rng.randrange(2)) for _ in range(d)]
            caps=[rng.randrange(1,9)+(0 if f else b) for f in first]
            profiles=set()
            for _ in range(8):
                a=tuple(rng.randrange(n+1-(0 if f else b)) for n,f in zip(caps,first))
                if any(a):profiles.add(a)
            if not profiles:continue
            t=tau(caps,profiles)
            k=max(map(sum,profiles))
            h=max(sum(1 for x,f in zip(a,first) if x and f) for a in profiles)
            for l in (1,2,9):
                large=[l*(n+(r-1 if f else 1-r)) for n,f in zip(caps,first)]
                lifted={tuple(l*(x+(r-2 if f and x else 0)) for x,f in zip(a,first)) for a in profiles}
                u=tau(large,lifted)
                assert (b+1)*u>l*t*(b-r+1)
                if all(first):assert u>=l*t+1
                assert max(map(sum,lifted))<=l*(k+(r-2)*h)
                count+=1
    print('mixed price tests',count)

def sharpness():
    for r,u,l in product(range(3,41),range(1,15),(1,2,31)):
        n=(r-1)*u+1
        k=n-u
        assert (r-1)*(n-k)<n
        assert l*(n+r-2)==(r-1)*l*(u+1)
        assert l*(n+r-1)>(r-1)*l*(u+1)
    print('threshold examples',38*14*3)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions must be enabled.')
    for r in range(3,6):block_tests(r)
    price_tests()
    sharpness()
