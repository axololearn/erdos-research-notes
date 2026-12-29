"""Small construction checks for grados.md, independent of asymptotic estimates.
The graph inserted at each triangle is K_{h,h,h}. Python 3.10+, assertions on.
"""
from itertools import combinations, product
from collections import Counter
if not __debug__:
    raise RuntimeError("Run without -O")


def system():
    lines = []
    for i,j in product(range(4),range(5)):
        s = 1+i%2
        lines.append(((i,j),(i,(j+s)%5),((i+1)%4,j)))
    counts = Counter(x for line in lines for x in line)
    assert len(counts) == 20 and set(counts.values()) == {3}
    pairs = {frozenset(e) for line in lines for e in combinations(line,2)}
    assert len(pairs) == 60
    triangles = {frozenset(t) for t in combinations(counts,3)
                 if all(frozenset(e) in pairs for e in combinations(t,2))}
    assert triangles == set(map(frozenset,lines))
    return lines, counts


def budgets(n,d):
    assert n*d%3 == 0
    if n%3 == 0:
        t = [d*(n//60 + (i < (n//3)%20)) for i in range(20)]
    else:
        r = 2*n%3
        q = (n-20*r)//3
        t = [(d//3)*(r+3*(q//20+(i < q%20))) for i in range(20)]
    assert 3*sum(t) == n*d
    assert 120*min(t) >= n*d and 30*max(t) <= n*d
    return t


def check(n,h,d):
    L=h*d
    lines, cells = system()
    t=budgets(n,d)
    # 27 vertices in each of the three parts. For each of eight differences
    # there is a perfect matching of triples. Any first L suffice as protection.
    V=list(product(range(3),repeat=3))
    H=[tuple(tuple((x0+i*b0)%3 for x0,b0 in zip(x,b)) for i in range(3))
       for b in product((1,2),repeat=3) for x in V]
    assert 27*L <= min(t) and max(t) <= len(H)
    pos = {}
    offset = 0
    for cell in cells:
        relevant = [(i,line.index(cell)) for i,line in enumerate(lines) if cell in line]
        tokens = []
        for v in V:
            for i,part in relevant:
                incident=[j for j in range(t[i]) if H[j][part] == v]
                assert len(incident)>=L
                tokens.extend((i,part,v,j,b) for b in range(h) for j in incident)
        assert len(tokens)%L == 0
        for j in range(0,len(tokens),L):
            block=tokens[j:j+L]
            assert len({token[0] for token in block}) == len({token[:3] for token in block})
            assert len({(i,a) for i,_,_,a,b in block}) == L
            for i,part,_,a,b in block:
                pos[i,a,part,b]=offset
            offset += 1
    assert offset == n
    g = [set() for i in range(n)]
    for i in range(20):
        for j in range(t[i]):
            for p,q in combinations(range(3),2):
                for a,b in product(range(h),repeat=2):
                    u=pos[i,j,p,a]
                    v=pos[i,j,q,b]
                    assert u!=v and u not in g[v]
                    g[v].add(u)
                    g[u].add(v)
    assert all(len(row)==2*h*L for row in g)
    assert all(len(row & g[v]) == h for row in g for v in row)
    print(n,h,d,min(t),max(t),2*h*L,n*h*L)


if __name__ == "__main__":
    lines,cells=system()
    for n in range(1440,10001):
        for d in ([1,2,3,4,5] if not n%3 else [3,6]):
            t=budgets(n,d)
            assert all(sum(t[i] for i,l in enumerate(lines) if c in l)%d==0 for c in cells)
    print("n h d min_t max_t degree edges")
    for case in [(2101,1,3),(3811,2,3),(3812,2,3),(4800,2,1),(6111,3,1)]:
        check(*case)
