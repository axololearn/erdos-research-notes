"""Small control for q=4. This is outside the stated range of the lemma."""
from itertools import combinations
from collections import Counter
n=16
def fill(g,i):
    if i==n:
        return g
    fresh=[j for j in range(i+1,n) if len(g[j])<4]
    for x in combinations(fresh,4-len(g[i])):
        h=[s.copy() for s in g]
        for j in x:
            h[i].add(j)
            h[j].add(i)
        if any(len(h[a]&h[b])>1 for a in (i,*x) for b in range(n) if a!=b):
            continue
        ans=fill(h,i+1)
        if ans:return ans
    return None

g=fill([set() for i in range(n)],0)
if g is None or any(len(s)!=4 for s in g):
    raise ValueError('degree')
if any(len(g[a]&g[b])>1 for a,b in combinations(range(n),2)):
    raise ValueError('square')
B=[{u for u in range(n) if not g[u]&g[v]} for v in range(n)]
cuts=Counter()
for mask in range(1,1<<(n-1)):
    C={i for i in range(n) if mask>>i&1}
    b=sum(len(B[i]-C) for i in C)
    cuts[len(C),b]+=1
    d=[len(C&s) for s in g]
    if sum((x-len(C)//4)**2 for x in d)!=b+(len(C)%4)**2:
        raise ValueError('energy')
print([sorted(s) for s in g])
for k in range(1,n):
    print(k,min(b for t,b in cuts if k==t))
