"""Verifica las tres excepciones cúbicas del teorema 7 de CvB, G y J."""
from collections import Counter
from itertools import combinations

common = [(0,1),(1,2),(1,3),(2,4),(3,5),(4,5)]
both = common + [(0,8),(4,7),(5,6),(6,8),(6,13),(7,9),(7,12),
                 (8,10),(9,11),(10,12),(11,13),(12,13),(2,10)]
graphs = [both + [(0,9),(3,11)], both + [(0,11),(3,9)],
          common + [(0,8),(0,7),(2,6),(3,9),(4,15),(5,20),
                    (6,8),(7,9),(6,10),(7,13),(8,18),(9,21),
                    (10,14),(10,15),(11,14),(11,12),(11,16),(12,15),
                    (12,13),(13,17),(14,18),(16,17),(16,19),(17,21),
                    (18,19),(19,20),(20,21)]]

def test(edges):
    n = 1 + max(max(e) for e in edges)
    N = [set() for _ in range(n)]
    for a,b in edges:
        assert a != b and b not in N[a]
        N[a].add(b)
        N[b].add(a)
    assert all(len(x) == 3 for x in N)
    assert all(N[a].isdisjoint(N[b]) for a,b in edges)
    for v in range(n):
        seen={0 if v else 1}
        for _ in N:
            seen |= {b for a in seen for b in N[a] if b!=v}
        assert len(seen)==n-1
    def alpha(A):
        if not A:
            return 0
        a = min(A)
        return max(alpha(A-{a}), 1+alpha(A-{a}-N[a]))
    assert 8*alpha(set(range(n)))<3*n

    def cycles(path):
        a = path[0]
        if len(path)>2 and a in N[path[-1]]:
            if path[1]<path[-1]:
                yield frozenset(path)
            return
        for b in sorted(N[path[-1]]):
            if b>a and b not in path and N[b].isdisjoint(path[1:-1]):
                yield from cycles(path+[b])

    C = [c for a in range(n) for c in cycles([a])]
    assert len(set(C)) == len(C)
    print(n, alpha(set(range(n))),sorted(Counter(map(len,C)).items()))
    corners = {(a,b,c) for b in range(n) for a,c in combinations(sorted(N[b]),2)}
    used = [{p for p in corners if set(p)<=c} for c in C]
    for c,U in zip(C,used):
        assert len(c)==len(U)
    calls = Counter()
    def search(rest,available,S):
        k=len(S)
        calls[k] += 1
        if not rest:
            H = {(a,b) for a,b in combinations(S,2) if len(C[a]&C[b])==2}
            assert len(H)==len(edges)
            tris = [frozenset(combinations(t,2)) for t in combinations(S,3) if set(combinations(t,2))<=H]
            def pack(ts,k):
                if not k:
                    return []
                for p,t in enumerate(ts):
                    ans=pack([u for u in ts[p+1:] if t.isdisjoint(u)],k-1)
                    if ans is not None:
                        return [t]+ans
            ans=pack(tris,(3*n+7)//8)
            print('REAL',len(S),len(tris),bool(ans), sorted(map(len,[C[i] for i in S])))
            assert any(set(combinations(t,2))<=H for t in combinations(S,4))
            if n==14:
                assert ans is None and pack(tris,5)
                M = {frozenset(e) for e in combinations(S,2) if e not in H}
                V = set().union(*M)
                U = {min(V)}
                for _ in V:
                    U |= set().union(*(e for e in M if U & e))
                assert len(S)==8 and len(V)==7 and U==V
                assert all(sum(v in e for e in M)==2 for v in V)
            else:
                assert ans
            return 1
        p = min(rest)
        return sum(search(rest-used[i], [j for j in available
                                    if len(C[i]&C[j])<=2],S+[i])
                   for i in available if p in used[i])
    count = search(corners, list(range(len(C))),[])
    print(count,sorted(calls.items()))
    return count, sum(len(c)==5 for c in C)


assert [test(E) for E in graphs]==[(1,7),(0,8),(1,11)]
