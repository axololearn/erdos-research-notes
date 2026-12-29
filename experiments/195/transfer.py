"""Integer and rational tests for the transfer in notes/195/momentos.md."""
from collections import Counter
from fractions import Fraction
from math import comb

def check_node(Q,scale,r,b):
    if r%(2*scale)==b%(2*scale) or (r-b)%scale:raise ValueError
    R=12*Q
    xs=range((2*b-r)%Q,6*Q,Q)
    assert len(xs)==6
    c_count=Counter()
    d_count=Counter()
    for x in xs:
        assert x%(2*scale)==r%(2*scale)
        for k in range(13,22):
            y=b+Q*k
            c,d=2*y-x,3*y-2*x
            assert 2*x<y and c%Q==r and d%Q==(2*r-b)%Q
            assert d%(2*scale)==b%(2*scale)
            assert c-R>=2*(y-R) and d-R>=3*(y-R)
            c_count[c]+=1
            d_count[d]+=1
    assert max(c_count.values())==3
    assert max(d_count.values())==2
    return sum(c_count.values())

def main():
    count=nodes=0
    for depth in range(1,7):
        Q=1<<depth
        for r in range(Q):
            for b in range(Q):
                if r!=b:
                    scale=(b-r)&(r-b)
                    count+=check_node(Q,scale,r,b)
                    nodes+=1
    print('ordered leaf pairs',nodes,'charges',count)
    for p in range(7):
        A=2**(p+1)*(1-Fraction(1,3**(p+1)))
        assert 3*A/Fraction(2**p)+Fraction(2,3**p)==6
        if p==1:assert A+1==Fraction(41,9)
        for depth in range(10):
            values=[Fraction(1)]
            for i in range(depth):
                values=[child for h in values for child in (h*A,h)]
            assert sum(values)==(1+A)**depth
            assert sum(values)==sum(comb(depth,k)*A**k for k in range(depth+1))
    print('7 integer powers and 10 depths checked with exact fractions')

if __name__=='__main__':main()
