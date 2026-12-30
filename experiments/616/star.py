"""Independent small checks on the traces from estrella.md."""
from itertools import combinations
for t in [2, 3, 4, 5]:
    K = set(range(3*t+1))
    B = K - {0, 1, 2}
    x = 3
    U0 = {0, 1} | set(range(4,t+2))
    ordinary = [(K-set(u), set(u)<=B) for u in combinations(K, t)
                if set(u) != U0]
    special = [(set(a), True) for a in combinations(sorted(B), 2*t)
               if x in a]
    assert (B-U0, True) in special
    forced = [(e,w) for e,w in ordinary if len((K-e)-B)==1]
    assert all(not w for e,w in forced)
    assert all(3*sum(z in e for e,w in forced)>len(forced) for z in K)
    if t <= 3:
        H = [e | ({-1} if w else set()) for e,w in ordinary+special]
        assert all(a&b&c for a,b,c in combinations(H,3))
    print(t,len(ordinary),len(special),len(forced))
