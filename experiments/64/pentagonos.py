"""Exact short-cycle discount and vertex accounting. See pentagonos.md."""
from itertools import product
from fractions import Fraction as Q
from functools import cache
from bandas import admissible
from contactos import allowance, ceil_root, T

UNIT = 10**44


@cache
def lower(i):
    # t^(i/20), scaled by UNIT
    return ceil_root(UNIT**20 * T**i, 20) - 1


def balances():
    best = 10000*UNIT
    cases = 0
    for a,b,c,d in product(range(15),range(29),range(29),range(15)):
        D = [0,a,b,c,d]
        if any(abs(D[i]-D[i-1])>14 for i in range(5)): continue
        parents = [[j%5 for j in (i-1,i) if D[j]+D[(j+1)%5]==2*D[i]-14]
                   or [None] for i in range(5)]
        for choices in product(*parents):
            used = set(choices)
            # Units UNIT/1000. At exits t^(-1/2), at entries -t^(-1/2).
            val = sum(1000*(lower(2*D[i]-10) if x is not None
                            else -lower(2*D[i]-10)-1) for i,x in enumerate(choices))
            # C = (1+t)*t^(-1/2+1/5+(D_i+D_{i+1})/20)
            offers = [1544*lower(D[i]+D[(i+1)%5]-6) for i in range(5) if i not in used]
            val += sum(offers)-min(offers)
            val -= sum(152*(lower(2*D[i])+1) for i in range(5)
                       if i in used and (i-1)%5 in used)
            best = min(best,val)
            cases += 1
            assert val > 0
    print('local',cases,best*10**9//(1000*UNIT))


def repeated():
    D = {}
    for d in range(17,86):
        if not admissible(d): continue
        top = (2 << d.bit_length())//3
        cap = top-d
        for a,b,h in product([1,2],[1,2],[2,3]):
            for i in D:
                j = d+a+b-h-i
                if j not in D:continue
                if not admissible(i+5-2*a) or not admissible(j+5-2*b):continue
                cap=max(cap,D[i]+D[j]+2*(a+b-h))
        D[d]=cap
        assert cap<=allowance(d)
    print('split',list(D.values()))


def terminal():
    def legal(d): return 1 << ((3*d+4).bit_length()-1) < 2*d+3
    rate=Q(93,100)
    assert 2**5*T**7 < rate**10
    total=sum((lower(20*m-12*((m+1)//2))+1)*2**sum(legal(2*i) for i in range(1,m+1))
              for m in range(1,201) if legal(m))
    upper=Q(total,UNIT)+2*rate**201/(1-rate)
    assert upper< Q(9,5)
    assert 8*rate**101/(1-rate)<Q(1,10)
    print('marked millionths',-(-upper*10**6//1))


if __name__ == '__main__':
    repeated()
    balances()
    terminal()
