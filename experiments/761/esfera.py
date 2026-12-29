"""Discrete checks for the spherical argument and the forest partition."""
from itertools import product
from random import Random
from math import comb


def model(x, k, heights):
    # Threshold rho=1000. Coordinates are integers, scaled by 10000.
    r = 1000
    t = len(x)
    assert max(map(abs,x)) == 10*r
    if any(sum(s*a >= 4*r for a in x) <= k for s in (-1,1)):
        return None
    i = next(j for j,a in enumerate(x) if abs(a)>=4*r)
    sign = 1 if x[i]>0 else -1
    free = {j for j,a in enumerate(x) if -sign*a>=r}
    free = set(sorted(free)[-k:])
    assert len(free)==k and min(free)>i
    layers = {}
    for j in range(i+1,t):
        h = heights[j]
        same = [abs(x[l]) for l in range(j+1,t) if x[l]*x[j]>0]
        g = min(abs(x[j]),sorted(same+[0]*k,reverse=True)[k-1])
        if j in free:
            assert g<=r
            layers[j] = (0,1)
        else:
            m = min(h, h*max(0,g-2*r)//r)
            high = (sign*x[j]<0)==((h-m)%2==0)
            layers[j] = (m if high else max(0,m-1),)
    return i,sign,layers


def adjacent(a,b):
    return a==b==0 or abs(a-b)==1


def groups():
    gen = Random(761)
    for trial in range(3000):
        k = gen.randint(1,6)
        t = gen.randint(2*k+5,2*k+22)
        h = [gen.randint(1,40) for _ in range(t)]
        x = [gen.randint(-9000,9000) for _ in range(t)]
        y = [a+gen.randint(-10,10) for a in x]
        x[0], y[0] = 4000,3999
        for j in range(1,2*k+3):
            x[j]=y[j]=10000*(-1)**j
        i,s,a = model(x,k,h)
        j,z,b = model(y,k,h)
        assert i<j and s==-z
        assert model([-u for u in x],k,h)==(i,-s,a)
        assert a[j]==(h[j],)
        for l in range(j+1,t):
            assert all(adjacent(u,v) for u in a[l] for v in b[l])


def partition(heights):
    t = len(heights)
    count = [2]
    for h in heights:
        count.append((h+1)*count[-1]+1)
    s = max(j for j in range(t) if count[j]<=t-j)
    birth = [s,s]
    first = [None,None]
    edges = [(0,1)]
    for j,h in enumerate(heights,1):
        n = len(birth)
        nxt = list(edges)
        for l in range(1,h+1):
            for a,b in edges:
                nxt.extend(((a+(l-1)*n,b+l*n),(b+(l-1)*n,a+l*n)))
        nxt.extend((a+h*n,(h+1)*n) for a in range(n))
        first = [c if c is not None else (j if l%2 and j>s else None)
                 for l in range(h+1) for c in first]+[None]
        birth = birth*(h+1)+[max(j,s)]
        edges = nxt
    cols = [x if x is not None else 0 for x in first]
    for i in range(count[s]):
        assert cols[i]==0
        cols[i]=s+i+1
    up = set()
    for a,b in edges:
        if cols[a]!=cols[b]:
            continue
        if cols[a]:
            assert min(a,b)<count[s]
        else:
            assert birth[a]!=birth[b]
            early = a if birth[a]<birth[b] else b
            assert early not in up
            up.add(early)


def numeric():
    # Sufficient LLL test using e<3 and powers of two t.
    for j in range(10,65):
        t, L = 1<<j, 20*j
        k = (t*L-1).bit_length()
        assert 3*comb(t,k)**2 << (2*k+2*(k+1)*L) < 1 << (L*L)


if __name__=='__main__':
    assert __debug__
    numeric()
    groups()
    for h in product(range(1,4),repeat=5):
        partition(h)
    print('55 integer inequalities, 3000 pairs of groups, 243 forest partitions')
