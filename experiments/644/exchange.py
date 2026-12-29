"""Brute force small uniform families. Checks the exchange and cover bounds.
Bit masks encode sets. The direct enumeration is independent of Lean.
"""
from itertools import combinations, combinations_with_replacement
from random import Random

def cuts(H,S):
    return all(x&S for x in H)
def test(n,k,H):
    t = min(x.bit_count() for x in range(1,1<<n) if cuts(H,x))
    s = max(0,k+1-t)
    def value(rows):
        return sum(max(0,sum(x>>i&1 for x in rows)-3) for i in range(n))
    p = min(map(value,combinations_with_replacement(H,6)))
    assert p<=3*s
    for a,b in combinations_with_replacement(H,2):
        d = (a&b).bit_count()
        if d+2*s<=k:
            L = max(2*s+d-p,k+d-2*p)
            assert all((y&~(a|b)).bit_count()<=L for y in H)
    if len(H)<=7:
        local = t<=2
    else:
        pairs = [x for x in range(1<<n) if x.bit_count()==2]
        local = all(any(cuts(F,x) for x in pairs) for F in combinations(H,7))
    if local:
        assert 4*p<=16*s-k+1 or 8*p<=3*k+8*s+1
        for w in range(1<<n):
            if not any((a&w)==a for a in H):
                continue
            m = w.bit_count()-k
            L = max((a&~w).bit_count() for a in H)
            if L>m:  # (3) assumes this restriction on W
                continue
            assert 6*(t-1)<=3*k+2*m+4*L+1
    return int(local)
def main():
    rng=Random(3137)
    count=good=0
    for n,k in [(4,2),(5,3),(6,3),(7,4),(8,5),(9,6)]:
        choices=[x for x in range(1<<n) if x.bit_count()==k]
        if n==4:
            families=(H for j in range(1,len(choices)+1) for H in combinations(choices,j))
        else:
            families=(rng.sample(choices,rng.randint(2,9)) for _ in range(120))
        for H in families:
            count+=1
            good+=test(n,k,H)
    print("families",count,"local",good)
if __name__=="__main__":
    main()
