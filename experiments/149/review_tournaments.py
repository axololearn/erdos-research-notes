from math import gcd, factorial, comb
from itertools import product
from collections import Counter
from functools import lru_cache

def odd_parts(n,l=1):
    if not n:
        yield ()
    for i in range(l,n+1,2):
        for a in odd_parts(n-i,i):
            yield (i,)+a

@lru_cache(None)
def admissible(profile):
    if not profile:
        return 1
    (a,ca),tail = profile[0],profile[1:]
    if any(c<0 for _,c in profile):
        return 0
    segs=[(b,c,gcd(a,b)) for b,c in tail]
    ans=0
    for vec in product(*(range(g+1) for b,c,g in segs)):
        x=ca
        new=[]
        weight=1
        for (b,c,g),t in zip(segs,vec):
            x-=t*b//g
            new.append((b,c-(g-t)*a//g))
            weight*=comb(g,t)
        if x>=0:
            ans+=weight*admissible(tuple(sorted(new)))
    return ans

for n in range(1,12):
    ans=0
    for p in odd_parts(n):
        freq=factorial(n)
        for a,q in Counter(p).items():
            freq//=a**q*factorial(q)
        freq*=2**sum((a-1)//2 for a in p)
        ans+=freq*admissible(tuple(sorted((a,5-(a-1)//2) for a in p)))
    print(n,divmod(ans,factorial(n)))
