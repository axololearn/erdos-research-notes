"""Finite checks for paired-star signs. Run python3 -B experiments/835/cover.py."""
from itertools import combinations
from math import comb
from random import Random
from orientation import systems


def orbit(A, n):
    """Generate the relabeling orbit, using adjacent transpositions."""
    start = frozenset(A)
    seen = {start}
    todo = [start]
    while todo:
        D = todo.pop()
        for i in range(n-1):
            E = frozenset(X^(3<<i) if (X>>i)&3 in (1,2) else X for X in D)
            if E not in seen:
                seen.add(E)
                todo.append(E)
    return sorted(seen, key=sorted)


def cycles(p):
    unseen = set(range(len(p)))
    out = []
    while unseen:
        x = start = min(unseen)
        size = 0
        while x in unseen:
            size += 1
            unseen.remove(x)
            x = p[x]
        assert x == start
        out.append(size)
    return out


def parity(p):
    return (len(p)-len(cycles(p)))%2


def labels(A, n):
    mask = (1<<n)-1
    rows = [tuple((X if (X>>i)&1 else X^mask)^(1<<i) for i in range(n))
            for X in sorted(A) if X < (X^mask)]
    inv = {star:x for x,row in enumerate(rows) for star in row}
    flat = sum(rows,())
    idx = {star:j for j,star in enumerate(sorted(inv))}
    assert len(inv) == len(flat) == comb(n,n//2-1)
    return rows,inv,parity([idx[t] for t in flat])


def maps(A, D):
    x,_,a = A
    _,inv,b = D
    g = [tuple(inv[t] for t in col) for col in zip(*x)]
    signs = [parity(p) for p in g]
    assert sum(signs)%2 == a^b
    return g


def check(A,D,C,n):
    ad,dc,ca = maps(A,D),maps(D,C),maps(C,A)
    out = []
    for i in range(n):
        p = [ca[i][dc[i][y]] for y in ad[i]]
        sizes = cycles(p)
        out.append(sizes)
    assert sum(z%2==0 for sizes in out for z in sizes)%2==0
    return out


def check_tetra(A,D,C,n,cycles_by_point):
    assert not (A&D or A&C or D&C)
    color = {X:c for c,family in enumerate([A,D,C]) for X in family}
    ks = [0]*n
    for T in combinations(range(n),4):
        left = sorted(set(range(n))-set(T))
        for rest in combinations(left[1:],n//2-3):
            R = sum(1<<x for x in rest)+(1<<left[0])
            cols = [color.get(R|(1<<x)|(1<<y)) for x,y in combinations(T,2)]
            if set(cols)=={0,1,2} and cols==cols[::-1]:
                for i in T:
                    ks[i]+=1
    for i,cs in enumerate(cycles_by_point):
        assert all(z%2==0 or 3*z>=n-1 for z in cs)
        assert ks[i]==cs.count(2)
    return ks


def trial(k):
    n = 2*k
    A = frozenset(systems(k))
    orbit_A = orbit(A,n)
    assert len(orbit_A)=={4:30,6:5040}[k]
    f = labels(A,n)
    disjoint = []
    for D in orbit_A:
        signs = [parity(p) for p in maps(f,labels(D,n))]
        assert len(set(signs))==1  # only asserted in these two small orbits
        if not (D&A):
            disjoint.append(D)
    print("k, orbit, disjoint from A:", k,len(orbit_A),len(disjoint))
    rng = Random(835)
    odd = set()
    for _ in range(120):
        D,C = rng.sample(orbit_A,2)
        counts = check(f,labels(D,n),labels(C,n),n)
        odd.add(sum(sum(z%2==0 for z in sizes)%2 for sizes in counts))
    print("numbers of odd signs in sampled triangles:", sorted(odd))
    count = 0
    for D,C in combinations(disjoint,2):
        if not D&C:
            counts = check(f,labels(D,n),labels(C,n),n)
            ks = check_tetra(A,D,C,n,counts)
            if not count:
                print("first disjoint triangle:",counts,"tetrahedra:",ks)
            count+=1
    print("pairs disjoint from each other and from A:", count)


if __name__ == '__main__':
    trial(4)
    trial(6)
