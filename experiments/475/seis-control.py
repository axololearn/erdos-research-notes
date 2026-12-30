"""Audit the scaling-orbit counts for six omissions, with no path search."""
from math import comb
import sys

def divisors_fixed(p, order):
    # Fixed omission sets are unions of orbits of length order.
    if order == 1:
        return (comb(p-1, 6) + p-1)//p
    return comb((p-1)//order, 6//order)

def target(p):
    total=divisors_fixed(p,1)
    counts={2:1,3:2,6:2}
    burnside=total
    for k,phi in counts.items():
        if (p-1)%k==0:
            burnside+=phi*divisors_fixed(p,k)
    assert burnside%(p-1)==0
    return (total*6//(p-1),burnside//(p-1),total)

assert __debug__
upper=int(sys.argv[1])
primes=[p for p in range(11,upper+1) if all(p%i for i in range(2,p))]
rows=[]
for path in sys.argv[2:]:
    with open(path) as f:
        for line in f:
            p,v,r,w,tries,depth,ok=line.split()
            p=int(p)
            assert ok=='OK' and int(depth)<=10*p
            assert (int(v),int(r),int(w))==target(p)
            rows.append(p)
assert sorted(rows)==primes
for a in (11,103):
    sums=[sum(target(p)[i] for p in primes if p>=a) for i in range(3)]
    print(a,upper,sum(p>=a for p in primes),*sums)
