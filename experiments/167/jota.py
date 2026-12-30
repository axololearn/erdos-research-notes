"""Check local covers on J. Python >=3.9. No external dependencies."""
from itertools import combinations

E=frozenset((u,v) for u,v in combinations(range(8),2)
            if v==7 or v-u in (1,2,5,6))
T=[frozenset(combinations(x,2)) for x in combinations(range(8),3)
   if set(combinations(x,2))<=E]
requests=[frozenset([e]) for e in E]
requests += [frozenset([e,f]) for e,f in combinations(E,2)
             if len(set(e+f))==3 and not any({e,f}<=t for t in T)]
assert (len(E),len(T))==(21,21)
spare=set()
for p in combinations(T,5):
    edges=E.union().difference(*p)
    if len(edges)==6:
        spare.add(edges)
assert len(spare)==98

def cover(A,clauses,limit):
    if len(A)>limit:
        return None
    c=next((c for c in clauses if A.isdisjoint(c)),None)
    if c is None:
        return A
    for e in sorted(c):
        B=cover(A|{e},clauses,limit)
        if B is not None:
            return B

cert={}
for k in reversed(range(5)):
    states={frozenset(s) for h in spare for s in combinations(h,k)}
    for S in states:
        bad=[p for p in requests if S.isdisjoint(p) and S|p not in cert]
        B=cover(S,bad+T,7+4*k)
        if B is not None:
            cert[S]=B
    print(k,len(states),sum(len(s)==k for s in cert))

# Recheck only the positive witnesses used in the proof.
assert frozenset() in cert
for S,B in cert.items():
    assert S<=B<=E and len(B)<=7+4*len(S)
    assert any(S<=h for h in spare)
    assert all(B&t for t in T)
    assert all(B&p or S|p in cert for p in requests)
