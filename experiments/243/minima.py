"""Future minima, checked by a descending sweep over two periods."""
from fractions import Fraction
from itertools import combinations
from math import lcm


def check(a):
    r=1-sum(Fraction(1,x) for x in a)
    l,m=lcm(*a[:-1]),lcm(*a)
    if r<=0 or m>5000 or r*l*a[-2]>=1:
        return (0,0,0)
    # A later value at t+dm with d>0 exceeds its translate at t.
    f=lambda t:t-sum(t//x for x in a)
    minima=[]
    nxt=f(2*m)
    for t in range(2*m-1,-1,-1):
        value=f(t)
        if t<m and value<nxt:
            minima.append(t)
        nxt=min(nxt,value)
    u=m*r
    assert u.denominator==1
    expected=[l*(j//(l*r)) for j in range(int(u))]
    assert minima[::-1]==expected
    assert [f(t) for t in expected]==list(range(int(u)))
    gaps=set(y-x for x,y in zip(expected,expected[1:]+[m]))
    assert len(gaps)==(1 if (1/(l*r)).denominator==1 else 2)
    return (1,len(gaps)==2,len(minima))


if __name__=='__main__':
    rows=[check(a) for k in (2,3,4) for a in combinations(range(2,29),k)]
    rows.extend(check((2,3,7,x)) for x in range(43,55))
    print('lists checked / with two gaps / total minima',*[sum(c) for c in zip(*rows)])
