"""Check local formulas exactly and full small instances before probability bounds."""
from collections import Counter
from itertools import combinations, product
from random import Random

if not __debug__:
    raise RuntimeError("Assertions are required")

def add(g,x,y):
    assert x != y
    g[x] |= 1<<y
    g[y] |= 1<<x

def local(q):
    m = q**3
    g = [0]*(3*m)
    squares = {i*i%q for i in range(q)}
    nu = next(i for i in range(q) if i not in squares)
    def norm(i,j):
        return (i*i-nu*j*j)%q
    def label(i,j,y):
        return ((i%q)*q+j%q)*q+y%q
    assert Counter(norm(i,j) for i,j in product(range(q), repeat=2)) == {
        t: (1 if not t else q+1) for t in range(q)}
    for i,j,y,a,b in product(range(q), repeat=5):
        x = label(i,j,y)
        z = m+label(a,b,y-a*i-b*j)
        p,s = a-2*i,b+2*nu*j
        center = 2*m+label(p,s,y-norm(i,j)-p*i-s*j)
        add(g,x,z)
        add(g,x,center)
        add(g,z,center)
    assert {x.bit_count() for x in g} == {2*q*q}
    for x,y in combinations(range(3*m),2):
        same = x//m == y//m
        common = (g[x]&g[y]).bit_count()
        if same:
            assert common == (0 if x//q == y//q else 2*q)
        elif (g[x]>>y)&1:
            assert common == 1
        else:
            assert common == q+1
    print('local q, vertices, edges:', q, 3*m, 3*m*q*q)
    return g

def full(q, incidence, seed):
    rng = Random(seed)
    m = q**3
    g = [0]*(36*m)
    def param(indices):
        # First indexing is fixed, except for the common random relabelling.
        first = rng.sample(indices,m)
        second = []
        for y in range(q):
            second.extend(rng.sample(first[y::q],q*q))
        return first, second
    def tags():
        copies = []
        for _ in range(4):
            hubs = rng.sample(range(4*m),4*m)
            row = [[[],[]],[[],[]]]
            col = [[[],[]],[[],[]]]
            for i,j,k in product(range(2),repeat=3):
                n = m//2 + int(i==k)
                selected = hubs[-n:]
                del hubs[-n:]
                row[i][j] += selected
                col[i^j][k] += selected
            assert not hubs
            copies.extend((row,col))
        return copies
    arcs = []
    for x,near in enumerate(incidence):
        while near:
            bit = near&-near
            y = bit.bit_length()-1
            if y>x:
                arcs.append((x,y))
            near -= bit
    assigned = tags()
    for t, hubs in enumerate(assigned):
        offset = 4*m*(t+1)
        A,B,C,D = [param(range(offset+j*m,offset+(j+1)*m)) for j in range(4)]
        for i,j in product(range(2),repeat=2):
            assert len(hubs[i][j]) == m
            labels = [A,B][i][j]+[C,D][j][i]+rng.sample(hubs[i][j],m)
            for x,y in arcs:
                add(g,labels[x],labels[y])
    assert Counter(a.bit_count() for a in g) == {4*q*q:32*m,16*q*q:4*m}
    failed = Counter()
    edgecount = 0
    for x,y in combinations(range(len(g)),2):
        count = (g[x]&g[y]).bit_count()
        if g[x] & (1<<y):
            edgecount += 1
            assert count == 1
        elif count*8<q:
            failed["hubs" if y<4*m else "hub+label" if x<4*m
                   else "one copy" if x//(4*m)==y//(4*m) else "two copies"] += 1
    print('full q, vertices, edges, pairs below q/8:', q,len(g),edgecount,dict(failed))

if __name__=='__main__':
    for q in (3,5,7):
        graph = local(q)
        if q<=5:
            full(q, graph, 600+q)
