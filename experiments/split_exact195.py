"""Complete split-tail decision for arbitrary finite signed prefixes.
A nonnegative ray is always listed before the negative ray after the prefix.
Only the finite prefix and a finite set of required bits need to be supplied.
"""
from finite_end195 import preference
from order195 import constraints


def test_prefix(p,choices=None):
    """Return required choices, or None for a contradictory node or order."""
    fail,edges=constraints(p)
    if fail:return None
    req=dict(choices or {})
    def require(x,y):
        if x>=0>y:return True
        if y>=0>x:return False
        k=(x-y)&(y-x)
        key=k,x%k
        want=(x//k)%2 ^ int(x<0)
        return req.setdefault(key,want)==want
    for d,c in edges:
        if not require(d,c):return None
    old=set(p)
    for a in p:
        if a<0:continue
        for h in range(1,a+1):
            b,c,d=a-h,a-2*h,a-3*h
            if b in old or c in old or d in old or d>=0:continue
            if c>=0:
                if not require(c,b):return None
            elif not require(d,c):return None
    return req


def brute_test(prefix,bits,n):
    from functools import cmp_to_key
    from order195 import internal
    def cmp(x,y):
        if x==y:return 0
        return -1 if preference(x,y,bits) else 1
    free=set(range(-n,n+1))-set(prefix)
    a=sorted((x for x in free if x>=0),key=cmp_to_key(cmp))
    b=sorted((x for x in free if x<0),key=cmp_to_key(cmp),reverse=True)
    assert not any(internal(list(prefix)+a+b))

if __name__=='__main__':
    for p,bit in [([3,23,13,1,7,15,9,5,11,8],1),([0,2,22,12,10,6,3,14,8,7,5,1,4],0)]:
        bits=test_prefix(p,{(1,0):bit})
        assert bits is not None
        brute_test(p,bits,600)
        print(p,'root',bit,'required nodes', sorted(bits.items()))
