"""Verify the two cycle records against exhaustive traversal of small graphs."""
from itertools import combinations, product
from collections import Counter

def compositions(n, k):
    for cuts in combinations(range(1, n), k - 1):
        ends = (0, *cuts, n)
        yield tuple(y-x for x,y in zip(ends,ends[1:]))

def graph(a, b, c):
    """Tails on the diagonal can be absorbed into c. Other tails are acyclic."""
    n = sum(a)+sum(b)+c+1
    adj = [set() for _ in range(n)]
    def edge(u,v):
        assert u!=v and v not in adj[u]
        adj[u].add(v)
        adj[v].add(u)
    i,j = 0,sum(a)+1
    edge(i,j)
    for x,y in zip(a,b):
        for _ in range(x):
            edge(i,i+1)
            i+=1
        for _ in range(y):
            edge(j,j+1)
            j+=1
        edge(i,j)
    for z in range(j,n-1):
        edge(z,z+1)
    edge(n-1,0)
    return adj

def brute(adj):
    """Split cycles by traversal of the edge from the last vertex to zero."""
    n=len(adj)
    lens=(set(),set())
    def dfs(s,x,path,seen):
        for y in adj[x]:
            if y==s and len(path)>=3:
                flag=s==0 and n-1 in (path[1],path[-1])
                lens[flag].add(len(path))
            if y>s and not (seen >> y & 1):
                dfs(s,y,path+[y],seen|1<<y)
    for s in range(n):
        dfs(s,s,[s],1<<s)
    return lens

def formula(a,b,c):
    weights=[0]
    for x,y in zip(a,b):
        weights.append(weights[-1]+x+y)
    plain={y-x+2 for x,y in combinations(weights,2)}
    def length(e):
        trace=(0,*e,1)
        return c+sum(b[i] if bit else a[i] for i,bit in enumerate(e))+sum(x!=y for x,y in zip(trace,trace[1:]))
    words=list(product(range(2),repeat=len(a)))
    table={w:length(w) for w in words}
    through=set(table.values())
    for w,z in table.items():
        deltas=[]
        for i in range(0,len(a)-1,3):
            vals=[table[w[:i]+t+w[i+2:]] for t in ((0,0),(0,1),(1,0),(1,1))]
            assert vals[0]+vals[3]-vals[1]-vals[2]==-2
            deltas.append(next(t-z for t in vals if t!=z))
        for step,mult in Counter(deltas).items():
            assert all(z+step*j in through for j in range(mult+1))
    if any((x+y)%2 for x,y in zip(a,b)):
        assert {z%2 for z in through}=={0,1}
    return plain,through

def main(limit):
    for n in range(5,limit+1):
        count=0
        records=set()
        for c in range(1,n-2):
            for k in range(1,(n-1-c)//2+1):
                for data in compositions(n-c-1,2*k):
                    a,b=data[:k],data[k:]
                    parts=brute(graph(a,b,c))
                    assert parts==formula(a,b,c),(a,b,c,parts)
                    records.add(tuple(sorted(parts[0]|parts[1])))
                    count+=1
        print(n,count,len(records),flush=True)

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 15)
