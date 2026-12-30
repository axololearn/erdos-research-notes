"""Search coefficient-wise collisions for four terminal pairs in a permuted ladder.
Each edge has one base-four digit, so adding two masks computes the incidence sum.
"""
from itertools import permutations
def paths(perm):
    m=len(perm)
    adj=[[] for _ in range(2*m)]
    def edge(i,j,e):
        adj[i].append((j,e));adj[j].append((i,e))
    for i in range(m-1):
        edge(i,i+1,i);edge(m+i,m+i+1,i+m-1)
    for i in range(m):
        edge(i,m+perm[i],2*m-2+i)
    def enum(x,y,seen,weight):
        if x==y:yield weight;return
        for z,e in adj[x]:
            if seen>>z&1==0:yield from enum(z,y,seen|1<<z,weight|1<<(2*e))
    return [list(enum(i,j,1<<i,0)) for i in (0,m-1) for j in (m,2*m-1)]
def check(perm):
    m=len(perm)
    w,x,y,z=paths(perm)
    sums={a+b for a in w for b in z}&{a+b for a in x for b in y}
    T=(4**(2*m-2)-1)//3
    return len(sums),[s for s in sums if s%(4**(2*m-2))!=T]

if __name__=='__main__':
    from collections import Counter
    for m in range(2,8):
        counts=Counter()
        for p in permutations(range(m)):
            a,b=check(p)
            counts[(a,len(b))]+=1
        print(m,counts[m,0],sum(counts.values()),flush=True)
    p=(1,0,3,2)
    P,Q,R,S=paths(p)
    assert 282900 in P and 65552 in S and 332048 in Q and 16404 in R
    assert 282900+65552==332048+16404
