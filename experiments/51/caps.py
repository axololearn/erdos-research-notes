"""Exact finite maxima over all witnesses with bounded odd valuations of phi."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import prod


def factors(n):
    d = 2
    while d*d <= n:
        while n % d == 0:
            yield d
            n //= d
        d += 1
    if n > 1:
        yield n


def check(v):
    if not v:
        raise ArithmeticError("failed check")


def val(n):
    return Counter(p for p in factors(n) if p>2)


def optimize(P, F):
    # Radical supports suffice. Drop only coordinates that cannot overflow
    # even if all primes in P are selected.
    cons = {p: val(p-1) for p in P}
    allcost = sum(cons.values(), Counter())
    active = [r for r in sorted(allcost) if allcost[r]>F(r)]
    box = tuple(F(r) for r in active)
    states = {(0,)*len(active):(Fraction(1), ())}
    for p in P:
        u = tuple(cons[p][r] for r in active)
        for a, (val0, old) in tuple(states.items()):
            v = tuple(b+c for b,c in zip(a,u))
            if any(t>d for t,d in zip(v,box)):
                continue
            pair = val0*Fraction(p,p-1),old+(p,)
            states[v] = max(states.get(v,pair),pair)
    opt, supp = max(states.values())
    target = prod(p-1 for p in supp)
    check(all(e<=F(r) for r,e in val(target).items()))
    check(opt==Fraction(prod(supp),target))
    return opt, supp, len(states)


def brute(P,F):
    best = 1
    for i in range(len(P)+1):
        for S in combinations(P,i):
            d = prod(p-1 for p in S)
            if all(e<=F(r) for r,e in val(d).items()):
                best = max(best, Fraction(prod(S),d))
    return best


def verify_local(P):
    # Count exceptions in a block by the loads of its small labels.
    for j in range(1,10):
        x = 2**j
        for S in (P,P[::2],P[1::2]):
            A = [p for p in S if x<p<=2*x]
            for z in (10,20,30):
                occ = Counter(r for p in A for r in set(val(p-1)) if r<z)
                for cap in range(1,7):
                    low = {r for r in occ if occ[r] < cap}
                    lost = [p for p in A if low.intersection(val(p-1))]
                    check(len(lost) <= sum(occ[r] for r in low) <= (cap-1)*len(low))


def main():
    ones = lambda r: (r-1)//2
    for X in (37,71,113):
        P = tuple(a for a in range(2,X+1) if next(factors(a))==a)
        verify_local(P)
        for label in (0,1,2,4,6,8,"variable"):
            F = ones if label=="variable" else (lambda r: label)
            opt, supp, states = optimize(P,F)
            if X==37:
                check(brute(P,F) == opt)
            witness = prod(p for p in P if all(F(r)>=p for r in val(p-1)))
            phi = prod(p-1 for p in P if witness%p==0)
            check(all(e<=F(r) for r,e in val(phi).items()))
            check(Fraction(witness,phi) <= opt)
            print(X,label,states,opt,','.join(map(str,supp)))


if __name__=="__main__":
    main()
