"""Find expanded classes via integer partitions of a small template."""
from collections import Counter
from sys import stdin

n,*g=map(int,stdin.readline().split())
assert len(g)==n and n==18
full=(1<<n)-1
edges=[0]*(1<<n)
for s in range(1,1<<n):
    v=(s&-s).bit_length()-1
    edges[s]=edges[s&(s-1)]+(s&g[v]).bit_count()
witness={}
for s in range(1,1<<(n-1)):
    t=full^s
    if max(edges[s],edges[t])>5:continue
    q=sum(1<<i for i,x in enumerate(g)
          if (x&(s if s>>i&1 else t)).bit_count()<=1)
    x=q
    while x:
        if not edges[x&s] and not edges[x&t]:witness[x]=s
        x=(x-1)&q
print(Counter(x.bit_count() for x in witness))
k,q,s=max((x.bit_count(),x,y) for x,y in witness.items())
print(k,q,s)
for x in (s,full^s):
    print([(j,i) for i in range(n) for j in range(i) if x>>i&x>>j&g[i]>>j&1])
