"""Finite checks for 600. Only integer arithmetic, no external dependencies."""
from collections import Counter
from itertools import combinations, product
from math import comb

if not __debug__:
    raise SystemExit("Enable assertions. Run without -O or -OO.")

def bits(S):
    while S:
        v = S & -S
        yield v
        S -= v

def petals():
    # Sharpness examples of petalos.md. Verify every deletion by an independent DP.
    checks = 0
    n = 10
    for r in (1, 2, 3):
        for g in (1, 2, 3):
            if g < r:
                continue
            reserve = (1 << g) - 1
            block = (1 << (r+1)) - 1
            groups = [block << j for j in range(g, n-r, r+1)]
            for k in range(1, n+1):
                q, s = divmod(k, r+1)
                H = {sum(B) for B in combinations(bits(reserve), k)}
                H |= {sum(B) | sum(P) for B in combinations(groups, q)
                      for P in combinations(bits(reserve), s)}
                expected = comb(g, k) if q == 0 else comb(g,k) + comb(len(groups),q)*comb(g,s)
                assert len(H) == expected
                for D in range(1 << n):
                    available = {h & ~D for h in H if 0 < (h & ~D).bit_count() <= r}
                    best = {0:0}
                    for edge in available:
                        for used, number in tuple(best.items()):
                            if not used & edge:
                                together = used | edge
                                best[together] = max(best.get(together,0),number+1)
                    assert max(best.values()) <= g + D.bit_count()
                    checks += 1
    print("deletions in sharpness families", checks)

def edge(x,y):
    assert x != y
    return (x,y) if x < y else (y,x)

def ternary(m):
    # Adjacency in K3^m means differing in every coordinate.
    root = (0,)*m
    U = tuple(product((1,2), repeat=m))
    def old(x,y):
        return all(a != b for a,b in zip(x,y))
    def third(x,y):
        return tuple(3-a-b for a,b in zip(x,y))
    def witnesses(x,y):
        return tuple(product(*(tuple({0,1,2} - {a,b}) for a,b in zip(x,y))))
    erased = set()
    def remove_triangle(x,y):
        assert old(x,y)
        z = third(x,y)
        assert old(x,z) and old(y,z)
        erased.update(edge(a,b) for a,b in combinations((x,y,z),2))
    def left(x):
        return x.count(2) % 2 == 0
    letters = {}
    for x in U:
        remove_triangle(root,x)
        letters[x] = {}
        for i in range(m):
            a = tuple(3-b if j == i else 0 for j,b in enumerate(x))
            letters[x][i] = edge(a,third(x,a))
            if left(x):
                remove_triangle(x,a)
    assert len(erased) == 3*(1+m)*(len(U)//2)
    used = set()
    histogram = Counter()
    supports = {x:[] for x in U}
    inserted = 0
    for x,u in combinations(U,2):
        equal = sum(a==b for a,b in zip(x,u))
        histogram[2**equal] += 1
        if equal != 2:
            continue
        assert left(x) != left(u) and not old(x,u)
        W = witnesses(x,u)
        assert len(W) == 4 and root in W
        for v in (x,u):
            S = {edge(a,third(v,a)) for a in W if a != root}
            assert len(S) == 3
            assert len(S.intersection(letters[v].values())) == 2
            assert all(len(S & T) <= 1 for T in supports[v])
            supports[v].append(S)
        remains = [a for a in W if edge(a,x) not in erased and edge(a,u) not in erased]
        assert len(remains) == 1
        for v in (x,u):
            e = edge(v,remains[0])
            assert e not in used
            used.add(e)
        inserted += 1
    assert all(edge(x,third(root,x)) in erased for x in U)
    assert inserted == len(U)*comb(m,2)//2
    print("K3^m",m,"witness counts",dict(sorted(histogram.items())),
          "erased",len(erased),"inserted",inserted,"gain",inserted-len(erased))
    return inserted-len(erased)

def block15():
    # Example of replacement between the same three fibres.
    pairs = tuple(map(frozenset, combinations(range(6),2)))
    offsets = [{0,1,2,4,5,7,9}, {0,2,3,6,7,8,10}, {1,3,5,6,13,14}]
    def adjacency(i,j,original):
        a,b = divmod(i,15)
        c,d = divmod(j,15)
        if a == c:
            return False
        if original:
            return pairs[b].isdisjoint(pairs[d])
        offset = {(0,1):0,(1,2):1,(0,2):2}[a,c]
        return (d-b)%15 in offsets[offset]
    V = range(45)
    tables = []
    for original in (True,False):
        edges = {(i,j) for i,j in combinations(V,2) if adjacency(i,j,original)}
        N = [set() for i in V]
        for i,j in edges:
            N[i].add(j)
            N[j].add(i)
        on = Counter(len(N[i] & N[j]) for i,j in sorted(edges))
        off = Counter(len(N[i] & N[j]) for i,j in combinations(V,2)
                      if (i,j) not in edges)
        if original:
            assert on == {1:270} and off == {6:225,2:135,3:360}
            cross = [len(N[i] & N[j]) for i,j in combinations(V,2)
                     if i//15 != j//15 and (i,j) not in edges]
            assert min(cross) == 3
        else:
            assert on == {2:240, 1:60}
        tables.append(edges)
        print("block15", "old" if original else "new", "edges",dict(on),"absent",dict(off))
    old,new = tables
    assert (len(old-new),len(new-old)) == (152,182)
    print("block15 changes",len(old-new),len(new-old))

def even_order():
    # Explicit large integral parameters chosen solely to verify the scale of
    # the new block. No assertion of primality is needed for this inequality.
    z = 2**127-1
    A = 12*z**3
    for l in (15,16,17,18):
        b = 1
        while (4*b)**l <= A//8:
            b *= 2
        assert A//8 < (4*b)**l and (2*b)**l <= A//8
        guaranteed = (b**l + l*b*b)//(1+l*b*b)
        assert guaranteed > 4*z*z
        print("even block",l,"lower ratio integer part", guaranteed//(4*z*z))

if __name__ == "__main__":
    petals()
    assert ternary(5)<0 and ternary(7)<0 and ternary(9)>0
    block15()
    even_order()
