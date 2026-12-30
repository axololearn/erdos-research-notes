from itertools import combinations as C
F=[f for f in C(range(13),5) if len(set(map(sum,C(f,2))))==10]
def forms(f,k):
 return {sum(t) for t in C(f,k)}|{sum(t)-x for x in f for t in C(set(f)-{x},k+1)}
print(len(F))
P=[(forms(f,2),forms(f,4)) for f in F]
def inter(L):return set.intersection(*L) if L else None
print(inter([t for s,t in P]))
print(inter([s for s,t in P]))
ss=[(x,inter([t for s,t in P if x not in s]))for x in set.union(*(s for s,t in P))]
print([p for p in ss if p[1] is None or p[1]])
g=[(forms(f,3),forms(f,4)) for f in F]
print(max(len(inter([b for a,b in g if x not in a])) for x in set.union(*(s for s,t in g))))
for z in range(51):
 PP=[p for f,p in zip(F,P) if sum(f)!=z]
 assert not inter([t for s,t in PP])
 ss=[(x,inter([t for s,t in PP if x not in s]))for x in set.union(*(s for s,t in PP))]
 assert all(x in (9,11,12,13,15) or t==set() for x,t in ss)
