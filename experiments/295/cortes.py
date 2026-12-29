"""Finite checks of prefix exchange and the charging rule. Python 3.10+."""
from fractions import Fraction as F
from itertools import product


def reciprocal_sum(A):
    return sum((F(1,x) for x in A), F(0))


def lists(next_min, count, residual=F(1)):
    if count == 1:
        if residual.numerator == 1 and residual.denominator >= next_min:
            yield (residual.denominator,)
        return
    low = max(next_min, 1 + residual.denominator//residual.numerator)
    high = (count*residual.denominator-1)//residual.numerator
    for q in range(low,high+1):
        if reciprocal_sum(range(q,q+count)) < residual:
            break
        for rest in lists(q+1,count-1,residual-F(1,q)):
            yield (q,)+rest


def check_shortest(N):
    h = 1
    while reciprocal_sum(range(N,N+h)) < 1:
        h += 1
    for k in range(h,3*N+1):
        sol = set(lists(N,k))
        if sol:
            break
    assert sol
    assert all(reciprocal_sum(s)==1 and len(s)==k and min(s)>=N and
               all(x<y for x,y in zip(s,s[1:])) for s in sol)
    exchanges = 0
    values = sorted({q for s in sol for q in s})
    for bound in values:
        by_value = {}
        for s in sol:
            left = tuple(x for x in s if x<bound)
            right = s[len(left):]
            x = reciprocal_sum(left)
            lengths,heads,tails = by_value.setdefault(x, (set(),set(),set()))
            lengths.add(len(left))
            heads.add(left)
            tails.add(right)
        assert all(len(z)==1 for z,_,_ in by_value.values())
        for _,heads,tails in by_value.values():
            for left in heads:
                for right in tails:
                    assert left+right in sol
                    exchanges += 1
    print('N',N,'h',h,'k',k,'lists',len(sol),'exchanges',exchanges)


def check_weights():
    cases = 0
    for v in range(7):
        for w in product(range(4),repeat=6):
            a = F(1+v)
            start = a
            count = 0
            refined = 0
            for x in w:
                count += x>0 or a>2
                refined += x>0 or 2*a>7
                a = a/8 + x
            assert count + a <= start + 2*sum(w)
            assert 3*refined + a <= start + 4*sum(w)
            cases += 1
    print('profiles',cases)


if __name__ == '__main__':
    check_weights()
    for i in range(1,11):
        check_shortest(i)
