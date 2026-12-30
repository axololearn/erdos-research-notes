"""Five distinct prime factors with unrestricted exponents. Python >=3.8.
Run python3 -B experiments/470/cinco.py, with ocho.py in the same folder.
All endpoints and certificates are integral. See notes/470/cinco.md.
"""
from collections import Counter
from math import prod, gcd, isqrt
from ocho import central, odd_primes

P = list(odd_primes(200000))
stats = Counter()


def divisors(terms):
    ds = [1]
    for p,u,_ in terms:  # u = least allowed power
        f = 1
        old = ds.copy()
        while f < u:
            f *= p
            ds.extend(f*d for d in old)
        assert f == u
    return sorted(ds)


def shortcut(terms,m,a,U):
    """All last primes through the return value are safe. None = no cut."""
    cert = central(divisors(terms)[:-1])
    if not cert:
        return None
    L,g,z = cert
    S = a-m
    T = S-2*L+1
    if not (1 <= L <= m and m <= T+3*S and U*g <= T):
        return None
    for p,u,free in terms:
        if free:
            ds = divisors([b for b in terms if b[0] != p])
            s = 0
            for d in ds[:-1]:
                if p*u*(d-s) > T:
                    return None
                s += d
            if p*u*s+T < m:
                return None
    G = gcd(2*m, prod((p*u-1)//(p-1) for p,u,free in terms if not free))
    if all((z >> e) & 1 for e in range(G,L,G)):
        return U
    return (a-L)//(2*m-a)


def check(terms,m,e):
    ds = divisors(terms)
    assert ds[-1] == m and sum(ds) == 2*m+e
    L,g,z = central(ds[:-1])
    assert L <= e <= m+e-L or (e < L and (z >> e) & 1)
    stats["semiperfect"] += 1


def candidates(lo,hi):
    for p in range(lo,hi+1):
        if p % 2 == 0:
            continue
        assert isqrt(p) <= P[-1]
        for q in P:
            if q*q > p:
                yield p
                break
            if p % q == 0:
                break
        else:
            raise AssertionError("increase the sieve")


def walk(t,i,terms,m,a,A,B):
    # m = product of least powers, a = sigma(m), A/B bounds abundancy
    stats["nodes"] += 1
    if a >= 2*m:
        check(terms,m,a-2*m)
        return
    qs = P[i:i+t]
    assert len(qs) == t
    if A*prod(qs) <= 2*B*prod(q-1 for q in qs):
        stats["deficient"] += 1
        return
    cut = None
    if t == 1 and 2*B > A and len(terms) >= 3:
        U = (2*B-1)//(2*B-A)
        cut = shortcut(terms,m,a,U)
        if cut is not None and cut >= U:
            stats["complete cut"] += 1
            return
    if (2*B <= A or (2*B-A)*m < 2*(A*m-B*a)
            or (cut is not None and U-cut > 8 and a*B < A*m)):
        # Split an exponent. This choice affects only runtime.
        _,j = min((p*u,j) for j,(p,u,free) in enumerate(terms) if free)
        p,u,_ = terms[j]
        s = (p*u-1)//(p-1)
        assert A%p == B%(p-1) == a%s == 0
        walk(t,i,terms[:j]+[(p,u,False)]+terms[j+1:],m,a,A//p*s,B//(p-1)*u)
        walk(t,i,terms[:j]+[(p,u*p,True)]+terms[j+1:],m*p,a//s*(s+u*p),A,B)
        return
    assert t > 0
    if cut is not None:
        for p in candidates(max(P[i],cut+1),U):
            walk(0,0,terms+[(p,p,True)],p*m,a*(p+1),A*p,B*(p-1))
        stats["boundary interval"] += 1
        return
    for j in range(i,len(P)-t+1):
        qs = P[j:j+t]
        if A*prod(qs) <= 2*B*prod(q-1 for q in qs):
            return
        p = qs[0]
        walk(t-1,j+1,terms+[(p,p,True)],p*m,a*(p+1),A*p,B*(p-1))
    raise AssertionError("increase the sieve")


if __name__ == '__main__':
    walk(5,0,[],1,1,1,1)
    for key,count in sorted(stats.items()):
        print(key,count)
    print("All branches certified.")
