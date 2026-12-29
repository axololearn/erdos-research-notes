"""Independent check of order 53 link claims. Python 3.10+, no -O.

Input dependency: nauty geng. No imports from other research scripts.
"""
from collections import Counter
from functools import cache
from itertools import combinations, permutations, product
from pathlib import Path
from subprocess import check_output
import sys


def generate(n, geng):
    # Enumerate all triangle-free graphs, including low-degree cases.
    lines = check_output([geng, '-qt', str(n)]).splitlines()
    for code in lines:
        assert code[0] == n + 63
        bits = ''.join(format(b-63, '06b') for b in code[1:])
        adj = [set() for _ in range(n)]
        pairs = ((i,j) for j in range(n) for i in range(j))
        for (i,j), b in zip(pairs,bits):
            if b == '1':
                adj[i].add(j)
                adj[j].add(i)
        if min(map(len,adj)) < 2:
            continue
        assert all(not (adj[i] & adj[j]) for i in range(n) for j in adj[i])
        yield adj


def obstructed(adj):
    # Each partition into two vertex colours gives a clause on edge variables:
    # at least one monochromatic pair must be assigned its endpoint colour.
    # Store positive/negative literal sets, one bit per EDGE (not per colouring).
    n = len(adj)
    edges = [(i,j) for i,N in enumerate(adj) for j in N if i<j]
    clauses = []
    V = (1<<n)-1
    masks = [sum(1<<i for i in N) for N in adj]
    for S in range(1<<(n-1)):
        # A vertex without an opposite neighbour can switch sides, deleting
        # some literals and adding none. Iterating yields a stronger clause.
        if any(not (m & (V^S if S>>i & 1 else S)) for i,m in enumerate(masks)):
            continue
        pos = neg = 0
        for t,(i,j) in enumerate(edges):
            if (S>>i ^ S>>j)&1:
                continue
            if (S>>i)&1:
                pos |= 1<<t
            else:
                neg |= 1<<t
        clauses.extend(((pos,neg),(neg,pos)))
    assert clauses
    clauses.sort(key=lambda c:(c[0]|c[1]).bit_count())

    def search(yes,no):
        chosen = 0
        width = len(edges)+1
        for a,b in clauses:
            if a&yes or b&no:
                continue
            free = (a|b)&~(yes|no)
            size = free.bit_count()
            if not size:
                return None
            if size == 1:
                return search(yes|(free&a),no|(free&b))
            if size < width:
                width = size
                chosen = free & -free
        if not chosen:
            return yes
        r = search(yes|chosen,no)
        return r if r is not None else search(yes,no|chosen)

    witness = search(1,0)  # Global interchange of colours.
    if witness is None:
        return False
    # Confirm obstruction separately via paths in the binary implication graph.
    reach = [1<<i for i in range(2*n)]
    for t,(i,j) in enumerate(edges):
        s = witness>>t&1
        reach[2*i+s] |= 1<<(2*j+1-s)
        reach[2*j+s] |= 1<<(2*i+1-s)
    for j in range(2*n):
        for i in range(2*n):
            if reach[i]>>j&1:
                reach[i] |= reach[j]
    assert any(reach[2*i] == reach[2*i+1] for i in range(n))
    return True


def alpha_table(adj):
    @cache
    def alpha(S):
        if not S:
            return 0
        i = next(iter(S))
        T = S-{i}
        return max(alpha(T),1+alpha(T-adj[i]))
    return alpha


def constraints(adj,alpha):
    # Each independent triple T has incoming budget 4 minus alpha outside N[T].
    n = len(adj)
    V = frozenset(range(n))
    base = [len(N)+sum(len(N)+m<=7 for m in [1,3,6,9])-4 for N in adj]
    slacks = []
    for i,j,k in combinations(range(n),3):
        if i in adj[j] or i in adj[k] or j in adj[k]:
            continue
        residual = V-{i,j,k}-adj[i]-adj[j]-adj[k]
        gap = 4-alpha(residual)-base[i]-base[j]-base[k]
        if gap < 0:
            return None
        slacks.append(((i,j,k),gap))
    return base, slacks


def wagner(adj):
    assert len(adj)==8 and set(map(len,adj))=={3}
    for tail in permutations(range(1,8)):
        a = (0,)+tail
        if all({a[(i+1)%8],a[(i+4)%8],a[i-1]}==adj[a[i]] for i in range(8)):
            return True
    return False


def verify_link(adj,alpha,limits):
    n = len(adj)
    d = list(map(len,adj))
    e = sum(d)-3*n
    assert e <= 1
    V = frozenset(range(n))
    outgoing = [d[i]-4+alpha(V-{i}-N) for i,N in enumerate(adj)]
    base, slacks = limits
    assert min(g for _,g in slacks)<=2  # maximum star value >= 5
    # Infinity for vertices in no independent triple, without an assumed cap.
    high = [base[i]+min((g for T,g in slacks if i in T),default=float('inf'))
            for i in V]
    eligible = [i for i in V if d[i]==3 and outgoing[i]<=1]
    feasible = []
    for A in product((0,1),repeat=len(eligible)):
        X = {i for i,v in zip(eligible,A) if v}
        if all(len(X.intersection(T))<=g for T,g in slacks):
            feasible.append(len(X))
    cap = max(feasible)
    special = n==8 and set(d)=={3}
    if special:
        assert wagner(adj) and cap==2
        assert all(any(adj[t] & adj[j] - {i} for t in adj[i]-{j})
                   for i in V for j in adj[i])
    else:
        assert cap <= max(0,-e)
    for i in V:
        if d[i]>=5:
            assert outgoing[i]>=3
        if d[i]>=6:
            assert outgoing[i]>=4
        if n==8:
            assert d[i]<=4
            if d[i]==4:
                assert sum(d[j]==2 for j in adj[i])>=2
    if e<0:
        return 'negative'
    if any((d[i]==5 and high[i]<=2) or (d[i]>=6 and high[i]<=3) for i in V):
        return 'inadmissible'
    if e==1:
        assert sorted(d)==[3]*8+[4] and high==base
        assert all(outgoing[i]>=2 for i in adj[d.index(4)])
        return 'surplus'
    if special:
        return 'W'
    if n==8:
        assert sorted(d)==[2,2,3,3,3,3,4,4]
        assert all(d[j]==4 for i in V if d[i]==2 for j in adj[i])
        assert all(d[j]!=4 for i in V if d[i]==4 for j in adj[i])
        return 'mixed'
    assert n==10 and set(d)=={3} and set(high)=={1} and set(outgoing)=={2}
    return 'cubic10'


def nonbip(adj):
    # Propagate opposite-colour constraints by union of equivalence classes.
    classes = [{i} for i in range(len(adj))]
    for i in range(len(adj)):
        common = set().union(*(classes[v] for v in adj[i]))
        for v in common:
            classes[v] = common
    return any(i in classes[j] for i,N in enumerate(adj) for j in N)


def squares():
    def cost(D,C,p):
        spare = [D[i]-2-C[i-1]-C[i]+p for i in range(4)]
        saves = sum(x>=j for x in spare for j in (1,3,6,9))
        return 40-sum(C)-saves+p
    vals = [cost((9,9,8,8),(4,u,s,3),p)
            for u,s in product(range(2,12),repeat=2)
            for p in range(1,min(4,u,s,3)+1)]
    assert max(vals)==25
    assert max(cost((10,8,8,8),(3,)*4,p) for p in range(1,4))<=25
    assert [p for p in range(1,4) if cost((8,)*4,(3,)*4,p)>25]==[2]
    print('square maxima checked')


def component():
    X = lambda i: 1+i%8
    A = lambda i: 9+i%4
    Y = lambda i: 13+i%8
    V = range(21)
    G = [set() for _ in V]

    def add(i,j):
        assert i!=j
        G[i].add(j)
        G[j].add(i)

    # Construct only with the eight prescribed ordered links of X and
    # the two-step Y edges forced by opposite rungs in the links of A.
    for i in range(8):
        ring = (0,X(i+1),Y(i),A(i-1),X(i+4),A(i),Y(i-1),X(i-1))
        for pos,v in enumerate(ring):
            add(X(i),v)
            add(v,ring[pos-1])
            add(v,ring[(pos+4)%8])
        add(Y(i-1),Y(i+1))
    colour = [0,1,2,1,2,3,1,2,3,0,4,0,4,0,4,3,1,0,3,1,2]
    for v in V:
        assert len(G[v])==8
        N = sorted(G[v])
        link = [{N.index(y) for y in G[x] & G[v]} for x in N]
        assert wagner(link)
        sq = [S for S in combinations(N,4) if all(len(G[x]&set(S))==2 for x in S)]
        assert len(sq)==4
        assert all(len(set.intersection(*(G[x] for x in S)))==2 for S in sq)
        assert all(colour[x]!=colour[v] for x in N)
    for i,j,k in combinations(V,3):
        if j in G[i] and k in G[i] and k in G[j]:
            assert len({(colour[u]-colour[v])%5 in (1,4) for u,v in combinations((i,j,k),2)})==2
    print('W component and edge colouring checked')


def census(geng):
    kinds = Counter()
    totals = []
    for n in range(4,12):
        nb = cut = bad = 0
        for adj in generate(n,geng):
            if not nonbip(adj):
                continue
            nb += 1
            f = alpha_table(adj)
            limits = constraints(adj,f) if n>=8 else True
            if limits is None:
                continue
            cut += 1
            if not obstructed(adj):
                continue
            bad += 1
            assert n>=8
            kinds[verify_link(adj,f,limits)] += 1
        totals.append((nb,cut,bad))
        print(n,nb,cut,bad,flush=True)
    assert tuple(map(sum,zip(*totals[:4])))==(10,10,0)
    assert totals[4:]==[(37,32,7),(277,146,39),(2470,324,140),(29599,341,170)]
    print(kinds)
    assert [kinds[x] for x in ['surplus','W','mixed','cubic10']]==[2,1,1,4]


if __name__=='__main__':
    assert __debug__
    if len(sys.argv) != 2:
        raise SystemExit('Pass the path to nauty geng.')
    exe = Path(sys.argv[1]).resolve()
    census(exe)
    squares()
    component()
