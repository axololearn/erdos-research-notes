"""One-shell check, independent of the limiting argument. Run without -O."""
from annuli import ball, sub
from itertools import combinations, product
from collections import defaultdict
from decimal import Decimal as D, getcontext
from math import isqrt


def inspect(p, left, outer, width):
    assert all(p % i for i in range(2, isqrt(p)+1))
    assert 4*max(left, outer) < p*p
    B, S = ball(0, left), ball(outer-width, outer)
    E = [(x,y,sub(y,x)) for x in B for y in B if sub(y,x) in S]
    short = ball(1, width)
    bad = checked = pairs = one = total = 0
    for i in range(3):
        for rest in product(range(p), repeat=2-i):
            v = (0,)*i + (1,) + rest

            def ind(x):
                return tuple((x[j]-x[i]*v[j]) % p for j in range(3) if j != i)

            loss = sum(ind(t) == (0,0) for t in short)
            total += loss
            if loss:
                bad += 1
                continue
            cl = {x: ind(x) for x in B | S}
            labels = defaultdict(list)
            for z in S:
                labels[cl[z]].append(z)
            for L in labels.values():
                for x,y in combinations(L, 2):
                    assert not any(sub(z,x) == sub(y,z) for z in L)
            same = defaultdict(list)
            for x,y,z in E:
                a,b = cl[x], cl[y]
                assert cl[z] == tuple(t % p for t in sub2(b,a))
                same[a,b,z].append((x,y))
            checked += len(E)
            for M in same.values():
                for (x,y),(u,w) in combinations(M,2):
                    assert x != u and y != w
                    count = (sub(w,x) in S) + (sub(y,u) in S)
                    assert count < 2
                    one += count
                    pairs += 1
    assert total == len(short)
    assert checked == len(E)*(1+p+p*p-bad)
    print(p,left,outer,width,len(B),len(S),len(E),bad,checked,pairs,one)
    return one


def sub2(u,v):
    return (u[0]-v[0],u[1]-v[1])


def constants():
    getcontext().prec = 45
    u,v = D('.25'),D('.5')
    for _ in range(130):
        s = (u+v)/2
        if 2*s*(4*s).ln() + (1-s)*(1-s).ln()>0:
            v = s
        else:
            u = s
    for z in (s,D('.37')):
        C = -(1-z).ln()/(4*z).ln().sqrt()
        assert C < D('.738')
        print(z,C,z/(2-2*z)-D('.25'))


if __name__ == "__main__":
    print("p L2 R2 w ball shell edges discarded checked pairs one")
    assert sum(inspect(*a) for a in [(7,6,9,1),(11,11,16,2),(13,16,24,3)])>0
    constants()
