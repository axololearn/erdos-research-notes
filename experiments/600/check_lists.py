"""Independent finite controls of the lists in notes/600/fraccionaria.md."""
from math import comb
from itertools import combinations, product
from fractions import Fraction as F


def gain(hits):
    return (-3, 0, 2)[min(2, hits)]


def test():
    repeated = distinct = 0
    for q in range(2, 9):
        for t in range(1, q+1):
            for size in range(1, min(q+1, 6)):
                h = sum(gain(sum(i<t for i in draw)) for draw in product(range(q),repeat=size))
                assert h == 2*q**size - 5*(q-t)**size - 2*size*t*(q-t)**(size-1)
                repeated += 1
            for size in range(1, q+1):
                h = sum(gain(sum(i<t for i in draw)) for draw in combinations(range(q),size))
                expected = 2 - F(5*comb(q-size,t)+2*size*comb(q-size,t-1),comb(q,t))
                assert F(h,comb(q,size)) == expected
                if t == 2:
                    assert expected == F(2*size*(size-1)-3*(q-size)*(q-size-1),q*(q-1))
                distinct += 1
    print('with replacement',repeated,'without replacement',distinct)
    # The positive root of 2 exp(x)=5+2x lies between these reciprocal bounds.
    for z,sign in [(742171894,1),(742171895,-1)]:
        x=F(10**9,z)
        term=partial=F(1)
        for j in range(1,25):
            term*=x/j
            partial+=term
        upper=partial+term*x/25/(1-x/26)
        assert 2*partial > 5+2*x if sign==1 else 2*upper < 5+2*x
    print('reciprocal in (0.742171894,0.742171895)')


if __name__=='__main__':
    test()
