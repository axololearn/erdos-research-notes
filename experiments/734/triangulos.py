"""Verifica las leyes exactas y contrasta resoluciones para tres lados ancla."""
from collections import Counter
from itertools import permutations
from math import fsum, log
from dos_opciones import multiply


def lines(polynomial):
    q = 1 << (polynomial.bit_length()-1)
    F = range(q)
    mul = lambda x, y: multiply(x, y, polynomial)
    for x in F:
        yield tuple(x*q+y for y in F)
    for slope in F:
        if slope == 0 or slope&1:
            for c in F:
                yield tuple(x*q+(mul(slope,x)^c) for x in F)
    for t in range(1,q):
        for c in F:
            for bit in (0,1):
                yield tuple(x*q+(mul(t,mul(x,x))^c) for x in F if mul(t,x)&1 == bit)


def check(polynomial):
    q = 1 << (polynomial.bit_length()-1)
    n = q*q
    blocks = list(lines(polynomial))
    side = [[-1]*n for _ in range(n)]
    for j,block in enumerate(blocks):
        for x,y in permutations(block,2):
            assert side[x][y] < 0
            side[x][y] = j
    assert sum(v>=0 for row in side for v in row) == n*(n-1)
    for a,name in [(0,'vertical'), (2*q,'oblicua'),(q*(q//2+2),'fragmento')]:
        A = blocks[a]
        k = len(A)
        T = k*(k-1)*(n-k)
        out = set(range(n)).difference(A)
        hits, labels, anchors = Counter(), Counter(), Counter()
        information = 0.0
        for p,x in permutations(A,2):
            for y in out:
                b, c = side[p][y], side[x][y]
                assert len(set((a,b,c))) == 3
                hits[b,c] += 1
                labels[b,len(blocks[c])] += 1
                anchors[c] += 1
        assert len(hits)==T and set(hits.values()) == {1}
        assert all(cnt==(k-1)*(len(blocks[c])-1) for c,cnt in anchors.items())
        sizes = Counter()
        for c,cnt in anchors.items():
            sizes[len(blocks[c])] += cnt
        info = fsum(log(T/(anchors[b]*anchors[c])) for b,c in hits)/T
        exact = fsum(cnt*log(k*(n-k)/((k-1)*(len(blocks[b])-1)**2)) for b,cnt in anchors.items())/T
        assert abs(info-exact)<1e-11
        tv = sum(abs(labels[b,l]*T-cnt*sizes[l]) for b,cnt in anchors.items() for l in sizes)/(2*T*T)
        small = fsum(v*log(v*T/(anchors[b]*sizes[l])) for (b,l),v in labels.items())/T
        print(q,name,T,'TV longitud %.7f / I longitud %.7f / I identidad %.7f'%(tv,small,info))


if __name__ == '__main__':
    for f in [0b111,0b1011,0b10011,0b100101]:
        check(f)
