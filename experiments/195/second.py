"""Test the arithmetic of the growth lemma, not existence of an ordering."""
from itertools import product
from random import Random
from math import comb
from collections import Counter

def fib(n):
    a,b=0,1
    for _ in range(n):
        a,b=b,a+b
    return a

def test(d,choice,m,rng):
    q=1<<d
    counts=Counter()
    def visit(h,r,previous,blocks):
        step=1<<h
        if h==d:
            times=len(previous)
            assert len(blocks)==times+1
            entries=[x for block in blocks for x in block[r]]
            assert len(entries)==len(set(entries))==fib(2+times)
            assert all(x%q==r for x in entries)
            counts[times]+=1
            return len(entries)
        preferred=r+step*choice[step-1+r]
        later=2*r+step-preferred
        low=max(m-q,2*previous[-1]-q if previous else 0)
        y=low+(later-low)%(2*step)+rng.randrange(3)*(2*step)
        assert y%(2*step)==later
        created={}
        for target in range(preferred,q,step*2):
            source=(2*y-target)%q
            assert source%(2*step)==preferred
            projected=2*y-source
            assert projected%q==target and projected>=2*y-q
            assert projected>=(m-2*q)*(2**(1+len(previous)))
            initial=blocks[:max(1,len(blocks)-1)]
            prefix=[x for block in initial for x in block[source]]
            assert all(2*x<y for x in prefix)
            new=[2*y-x for x in prefix]
            assert len(new)==fib(1+len(previous))
            assert all(t%q==target and 3*y<2*t and t<=2*y-3*q for t in new)
            assert min(new)>max(t for b in blocks for t in b[target])
            created[target]=new
        return visit(h+1,preferred,previous+[y],blocks+[created])+visit(h+1,later,previous,blocks)
    assert visit(0,0,[],[{r:[r+3*q] for r in range(q)}])==fib(2*d+2)
    assert counts=={j:comb(d,j) for j in range(d+1)}

def main():
    if not __debug__:raise RuntimeError('Assertions disabled')
    rng=Random(195); trees=0
    for d in range(10):
        q=2**d
        choices=product([0,1],repeat=q-1) if d<=3 else ([rng.randrange(2) for _ in range(q-1)] for _ in range(8))
        for bits in choices:
            test(d,bits,10*q,rng)
            test(d,bits,20*q-1,rng)
            trees+=2
    print('Verified',trees,'trees. Counts for D=0,...,9:',*[fib(2*d+2) for d in range(10)])
if __name__=='__main__':main()
