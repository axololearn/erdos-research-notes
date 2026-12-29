"""Finite algebraic checks for resistencia, esfera and sustitucion.

These small models test local identities, not the asymptotic estimates.
"""
from itertools import combinations,product
from random import Random
if not __debug__:
    raise RuntimeError("Run without optimization")

def signatures():
    # Use h=9, two coordinates, the complete level of norm one in [0,2)^2.
    h=9
    labels=list(product(range(h),repeat=2))
    S={(0,1),(1,0)}
    counts=[0]*3
    for a,b,t in product(labels,labels,(1,2)):
        inv=pow(t,-1,h)
        x=[u*inv%h for u in a]
        y=[u*inv%h for u in b]
        adj=any(all((u+t*w)%h==v for u,w,v in zip(a,s,b)) for s in S)
        digit=any((v-u)%h>=2 for u,v in zip(x,y))
        def modular(p):
            wrap=lambda u,v:int(2*u>=h>2*v)
            return (sum((v%p-u%p+h*wrap(u,v))**2 for u,v in zip(x,y))-1)%p!=0
        other=any(map(modular,(2,3,5,7)))
        assert adj== (not digit and not other)
        counts[0 if adj else 1 if digit else 2]+=1
    print('sphere: edge, failed digit, failed norm',counts)

def local():
    # One crossed pair, two columns. Randomize the group numbering by
    # color and cell, and split the colors into two tables by the first bit
    # of their parameter in F_3 (first coefficient zero or nonzero).
    q=3
    L=4
    rng=Random(177600)
    V=list(product(range(q),repeat=3))
    cells=list(product((0,1),V))
    empty=set()
    edges=set()
    blocks=[[],[]]
    def transform(v):
        return v[2],v[1],v[0]
    for c in (0,1):
        allocation={}
        for p,r,k in V:
            color=(p,r,k)
            a,b={},{}
            for side,cell in cells:
                a[side,cell]=rng.sample(range(L),L)
            for u,v in product(range(q),repeat=2):
                norm=(u*u+v*v)%q
                point=(u,v,(norm+p*u+r*v+k)%q)
                plane=((2*u+p)%q,(2*v+r)%q,(k-norm)%q)
                b[point]=plane
            assert len(b)==len(set(b.values()))==q*q
            for side in (list(b),list(b.values())):
                for moving in (side,list(map(transform,side))):
                    for w in V:
                        if not any(w):continue
                        values={sum(x*y for x,y in zip(z,w))%q for z in moving}
                        assert len(values)==q
            for l,m in product(range(L),repeat=2):
                left={(c,x,a[0,x][l]) for x in b}
                right={(c,y,a[1,y][m]) for y in b.values()}
                def linked(one,two):
                    u,v,z=one[1]
                    p1,p2,r1=two[1]
                    return (u*p1+v*p2+r1-z)%q==0
                matching={(x,y) for x,y in product(left,right) if linked(x,y)}
                assert len(matching)==q*q
                assert len({x for x,y in matching})==len({y for x,y in matching})==q*q
                assert matching.isdisjoint(edges)
                edges.update(matching)
                if not c:blocks[bool(p)].append((color,l,m))
                allocation[color,l,m]=(left,right)
        assert set(allocation)==set(blocks[0]+blocks[1])
    assert len(edges)==2*q**5*L**2
    # Reusing all the numbers after partitioning a table must change no edge.
    for block in blocks:
        rng.shuffle(block)
        active,neutral=block[:5],block[5:]
        assert not set(active)&set(neutral)
        assert len(set(active+neutral))==len(block)
    print('local: columns, centers, auxiliary edges',2,sum(map(len,blocks)),len(edges))

def exchange():
    labels=list(product(range(3),repeat=2))
    V=set(range(len(labels)))
    edges={e for e in combinations(V,2) if all(i!=j for i,j in zip(*(labels[a] for a in e)))}
    def graph(E):
        G=[set() for _ in V]
        for x,y in E:G[x].add(y);G[y].add(x)
        return G
    G=graph(edges)
    W={e:G[e[0]]&G[e[1]] for e in edges}
    assert {len(x) for x in W.values()}=={1}
    def check(F,expected):
        H=graph(F)
        assert len(F)==expected and all(1<=len(H[x]&H[y])<=2 for x,y in F)
    stars=clones=0
    for x in V:
        for size in range(9):
            for U in combinations(V-{x},size):
                u=set(U)
                if not all(1<=len(G[y]&u)<=2 for y in U):continue
                orphan={e for e in edges if W[e]=={x}}
                kept={e for e in orphan if set(e)<=u}
                new={e for e in edges if x not in e and e not in orphan}
                new.update(kept)
                new.update(tuple(sorted((x,y))) for y in u)
                check(new,len(edges)-len(G[x])+size-len(orphan-kept))
                stars+=1
    for b in range(1,5):
        for X in combinations(V,b):
            for Y in combinations(V-set(X),b):
                origins={u:[u] for u in V-set(X)}
                for x,y in zip(X,Y):origins[y].append(x)
                kept={e for e in edges if set(e)<=origins.keys() and W[e]<=origins.keys()}
                new={tuple(sorted((x,y))) for a,c in kept for x in origins[a] for y in origins[c]}
                triangle_weight=sum((1+(a in Y))*(1+(c in Y)) for a,c in kept)
                check(new,triangle_weight)
                clones+=1
    print('verified free substitutions, simultaneous clones',stars,clones)

if __name__=='__main__':
    signatures()
    local()
    exchange()
