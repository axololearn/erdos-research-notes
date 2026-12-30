"""Directed steps of the two lifts on a fixed finite example, no graph construction."""
from itertools import combinations, permutations
h = 6
M = 5**6
coords = list(combinations(range(h), 2))
def prod(g, k):
    a,b = g
    c,d = k
    return (tuple((u+v)%5 for u,v in zip(a,c)),
            tuple((x+y+a[i]*c[j]-a[j]*c[i])%5
                  for x,y,(i,j) in zip(b,d,coords)))
def inv(g):
    return tuple(tuple((-a)%5 for a in x) for x in g)
def point(i):
    return tuple(int(j==i) for j in range(h)),(0,)*len(coords)
def step(i,j):
    return prod(inv(point(i)),point(j))
D = [7**i+7**j for i,j in combinations(range(4),2)]
assert max(D)*4*h < M
table = {(step(i,j),(j-i)*x%M):(i,j,x)
         for i,j in permutations(range(h),2) for x in D}
assert len(table)==h*(h-1)*len(D)
count = 0
for (g,z),(i,j,x) in table.items():
    assert table[inv(g),-z%M]==(j,i,x)
    for (l,w),(a,b,y) in table.items():
        k = (prod(g,l),(z+w)%M)
        ok = j==a and i!=b and x==y
        assert (k in table)==ok
        if ok:
            assert table[k]==(i,b,x)
            count += 1
assert count==h*(h-1)*(h-2)*len(D)
print("steps",len(table),"pairs",len(table)**2,"closures",count)
# A cyclic subgroup and a short interval, test all residues of a shift.
d0 = 5**2
w = M//d0
sizes = [sum(u%d0==0 for u in range(t-w,t+w+1)) for t in range(d0)]
assert min(sizes)>=M//(d0*d0)
print("common cyclic coordinates",min(sizes),max(sizes))
