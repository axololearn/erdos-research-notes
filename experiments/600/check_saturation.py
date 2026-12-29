"""Exact local and finite checks for notes/600/saturacion.md. Standard library."""
from collections import Counter
from itertools import combinations, product
from random import Random

if not __debug__:
    raise RuntimeError("Assertions are required")

def edge(g, x, y):
    assert x != y
    g[x].add(y)
    g[y].add(x)

def count(g):
    hist = Counter()
    for x, y in combinations(range(len(g)), 2):
        value = len(g[x] & g[y])
        if y in g[x]:
            assert value == 1 and x in g[y]
        else:
            hist[value] += 1
    return sum(map(len, g))//2, hist

def schlafli():
    # Equal-pair labels C are indexed after the six As and six Bs.
    g = [set() for _ in range(27)]
    pairs = [set(e) for e in combinations(range(6), 2)]
    for i, j in product(range(6), repeat=2):
        if i != j:
            edge(g, i, 6+j)
    for i, e in enumerate(pairs):
        for j in e:
            edge(g, 12+i, j)
            edge(g, 12+i, 6+j)
        for j in range(i):
            if e.isdisjoint(pairs[j]):
                edge(g, 12+i, 12+j)
    assert {len(w) for w in g} == {10}
    assert count(g) == (135, Counter({5:216}))
    return g

def lift(g, template, seed):
    rng = Random(seed)
    m = len(template)
    h = [set() for _ in range(m * len(g))]
    triangles = 0
    for x in range(len(g)):
        for y in sorted(g[x]):
            if x >= y:
                continue
            z, = g[x] & g[y]
            if z < y:
                continue
            triangles += 1
            copies = [rng.sample(range(u*m,(u+1)*m),m) for u in (x,y,z)]
            for a, b in combinations(copies,2):
                for i, near in enumerate(template):
                    for j in near:
                        edge(h,a[i],b[j])
    assert 6*triangles == sum(map(len,g))
    return h

def core(m=5, S=(0,1)):
    # H is constructed separately, without assuming a dimension bound for S.
    H = [set() for _ in range(3*m)]
    for i, t in product(range(m), S):
        for x,y in combinations([i, m+(i+t)%m, 2*m+(i+2*t)%m],2):
            edge(H,x,y)
    count(H)
    G = []
    parts = []
    meta = {}
    def new(part, data):
        i = len(G)
        G.append(set())
        parts[part].append(i)
        meta[i] = data
        return i
    def group():
        parts.append([])
        return len(parts)-1
    def join(a,b,c):
        for x,y in combinations((a,b,c),2):
            edge(G,x,y)
    core = []
    for role in range(3):
        k = group()
        core.append({(a,b):new(k,(a,b)) for a,b in product(range(m),repeat=2)})
    for i,j in combinations(range(3),2):
        for (a,b), x in core[i].items():
            for (c,d), y in core[j].items():
                if j*m+c in H[i*m+a] and j*m+d in H[i*m+b]:
                    edge(G,x,y)
    assert count(G)[0] == 3*(m*len(S))**2
    for i,j in combinations(range(3),2):
        for swap in (False, True):
            both, one, two, pp, qq = [group() for _ in range(5)]
            P = {(b,c):new(pp,(b,c)) for b,c in product(range(m),repeat=2)}
            Q = {(a,d):new(qq,(a,d)) for a,d in product(range(m),repeat=2)}
            for a,c in product(range(m),repeat=2):
                if j*m+c in H[i*m+a]:
                    zx,zy = new(one,(a,c)),new(two,(a,c))
                else:
                    zx = zy = new(both,(a,c))
                for b in range(m):
                    join(core[i][(b,a) if swap else (a,b)],zx,P[b,c])
                for d in range(m):
                    join(core[j][(d,c) if swap else (c,d)],zy,Q[a,d])
    independent = [set(g) for g in parts]
    for i,j in combinations(range(len(parts)),2):
        if i<3 and j<3:
            assert all(G[x]&G[y] for x,y in product(parts[i],parts[j]))
            continue
        XY = list(product(parts[i],parts[j]))
        if not any(y in G[x] for x,y in XY):
            independent.append(set(parts[i]+parts[j]))
            continue
        # Identify the shared coordinate directly from the realized edge set.
        a,b = next((a,b) for a,b in product(range(2),repeat=2)
                   if all((meta[x][a]==meta[y][b])==(y in G[x]) for x,y in XY))
        for k,u in product(range((m-1).bit_length()), range(2)):
            independent.append({x for x in parts[i] if (meta[x][a]>>k)&1==u}
                               |{x for x in parts[j] if (meta[x][b]>>k)&1!=u})
    covers = [0]*len(G)
    for s, group_members in enumerate(independent):
        for x in group_members:
            assert G[x].isdisjoint(group_members)
            covers[x] |= 1<<s
    for x,y in combinations(range(len(G)),2):
        assert G[x]&G[y] or covers[x]&covers[y]
    edges, hist = count(G)
    print('n, edges, uncovered without common neighbor, independent sets:',
          len(G), edges, hist[0], len(independent))

if __name__ == '__main__':
    core()
    d = schlafli()
    h = lift(d, d, 600)
    edges, hist = count(h)
    assert min(hist) >= 5
    print('lift n, edges, degree, min and max over nonedges:',
          len(h), edges, sorted({len(w) for w in h}), min(hist), max(hist))
