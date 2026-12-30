"""Finite implementation of notes/635/estados.md. Only standard Python.

run(n,t,size,loss) takes integer upper bounds S0 and K, not asymptotic constants.
The algorithm is exact under the hypotheses in the note. Small test calls use
independently checked bounds. It is not a practical solver for large n.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
from math import isqrt

def edge(t, a, b):
    d = abs(a-b)
    return d >= t and a % d == 0

def independent(t, values):
    return all(not edge(t,a,b) for a,b in combinations(values,2))

def kernel(n, t, z):
    assert 1 <= z <= n and z%2 and t >= 2
    m = defaultdict(Fraction)
    def add(y, r):
        if 1 <= y <= n and edge(t,y,z):
            assert y % 2 == 0
            m[y] += r
    for p in range(3,z+1,2):
        if z % p or any(p % d == 0 for d in range(3,isqrt(p)+1,2)):
            continue
        a = Fraction(2*p.bit_length(),z.bit_length()-1)
        d = p
        while z % d == 0:
            for i in (-3,-1,1,3):
                add(z+i*d,a)
            d *= p
    upper = 0
    for y in range(2,n+1,2):
        D = y & -y
        u = y//D
        if y-u == z and n < y+u:
            upper += 1
            add(y,1)
        if abs(z-y) == u and (z//u)**5 >= z:
            add(y,1)
    assert upper <= 1 and sum(m.values()) <= 4096
    dist = {y:v/8192 for y,v in m.items()}
    dist[None] = 1-sum(dist.values())
    return dist

empty = frozenset()

def run(n, t, size, loss):
    assert n >= 1 and t >= 2 and size >= 0 and loss >= 0
    odds = frozenset(range(1,n+1,2))
    evens = range(2,n+1,2)
    nbr = {y:frozenset(z for z in odds if edge(t,y,z)) for y in evens}
    prob = {z:kernel(n,t,z) for z in odds}
    root = {y:Fraction(1,2*n) for y in evens}
    root[None] = 1-sum(root.values())
    steps = 2*loss+size
    delta = Fraction(1,(2**(16*steps))*(n**(2*loss))*2*(steps+1)*4**size)
    states = {(empty,empty):Fraction(1)}
    terminal = {empty:odds}
    peak = 1
    for j in range(steps+1):
        nxt = defaultdict(Fraction)
        for (T,A), val in states.items():
            neighbors = empty.union(*(nbr[y] for y in T))
            if len(neighbors)>size:
                continue
            if j < 2*loss:
                B,dist = A,root
            elif neighbors == A:
                terminal[T] = T | (odds-neighbors)
                continue
            else:
                z = min(neighbors-A)
                B,dist = A | {z},prob[z]
            for y, weight in dist.items():
                if y is None or y in T:
                    U = T
                else:
                    if len(T)==size or any(edge(t,y,x) for x in T):
                        continue
                    U = T | {y}
                nxt[U,B] += val*weight
        assert sum(nxt.values()) <= 1
        states = {key:v for key,v in nxt.items() if v>=delta}
        peak = max(peak, len(states))
        if not states:
            break
    else:
        raise AssertionError("states after the last level")
    return terminal, peak

def check(n, t):
    # Brute force every independent even set. Compute size and loss from these
    # test instances only. For K we use a valid integral matching supported by q:
    # one may always take the empty matching and K = size.
    odds = frozenset(range(1,n+1,2))
    evens = range(2,n+1,2)
    values = {}
    for j in range(len(evens)+1):
        for a in combinations(evens,j):
            if independent(t,a):
                values[frozenset(a)] = (j + sum(all(not edge(t,z,y) for y in a)
                                                for z in odds), -j)
    val = max(values.values())
    winners = {a for a,v in values.items() if v == val}
    size = -val[1]
    # Max matching with edges where 8192 q >= 1.
    def matched(T):
        use = {}
        def assign(y, seen):
            for z in sorted(odds):
                if z in seen or kernel(n,t,z).get(y,0)*8192 < 1:
                    continue
                seen.add(z)
                if z not in use or assign(use[z],seen):
                    use[z] = y
                    return True
            return False
        return sum(assign(y,set()) for y in sorted(T))
    k = max(size-matched(a) for a in winners)
    out, peak = run(n,t,size,k)
    assert winners <= set(out)
    assert all(independent(t,s) for s in out.values())
    assert max(map(len,out.values())) == val[0]
    print('N',n,'t',t,'answer',val[0],'S0',size,'K',k,'minima',len(winners),'peak',peak)

def known_triple():
    # wwwwwwwoooo's exchange as parametrized in Ibáñez Sánchez, §1.
    # Check one path of the trial, without enumerating [1,n].
    X = 2**61
    A = 2**67
    a = (2*X-1)//3
    m = (X-1)*a
    t = 15479362044417857045715362943950
    n = (A-1)*X*a
    center, left, right = A*m, n, 2*X*((A+1)//3)*(X-1)
    S = {center, left, right}
    assert len(S) == 3 and independent(t,S)
    nbr = {}
    for y in S:
        u = y//(y&-y)
        # A forbidden proper divisor of u would have odd cofactor
        # between three and floor(u/t).
        assert y <= n and y % 2 == 0 and u >= t
        assert all(u%d for d in range(3,u//t+1,2))
        nbr[y] = {z for z in (y-u,y+u) if 1<=z<=n}
        assert all(edge(t,y,z) for z in nbr[y])
    assert nbr[center] == {center-m,center+m}
    assert nbr[left] == {center-m} and nbr[right] == {center+m}
    for j in range(3):
        for T in combinations(S,j):
            assert len(nbr[center]-set().union(*(nbr[y] for y in T))) < 3-j
    # size=3, loss=1 via W[left,center-m] = W[right,center+m] = 1.
    # Pick center then empty, then use only the reservation terms.
    seen = set()
    T = {center}
    probability = Fraction(1,2*n)*Fraction(1,2)
    for y in (left,right):
        z = min(set().union(*(nbr[w] for w in T))-seen)
        u = y//(y&-y)
        assert y-u == z and n < y+u
        T.add(y)
        seen.add(z)
        probability /= 8192
    assert T == S and seen == nbr[center]
    p0 = Fraction(1,2**(16*5)*n**2)
    assert probability >= p0
    print('known exchange',n,'size',len(S),'loss',1,'real choices',len(seen))

if __name__ == '__main__':
    for n,t in [(1,2),(8,2),(13,3),(18,2),(18,5),(16,8),(20,6),(21,4)]:
        check(n,t)
    known_triple()
