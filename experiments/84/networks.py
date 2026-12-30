"""Check cycle lengths for small networks by exhaustive enumeration per assignment."""
from itertools import product, combinations
from ladder import graph, brute, formula

def piece(d):
    if isinstance(d,int):
        return [{x for x in (i-1,i+1) if 0<=x<=d} for i in range(d+1)], set(),{d}
    a,b=d
    g=graph(a,b,1)
    g[0].remove(len(g)-1)
    g[-1].remove(0)
    internal,with_closure=formula(a,b,1)
    return g,internal,{z-1 for z in with_closure}

def compare(edges,details,cycles):
    adj=[set() for _ in range(1+max(max(e) for e in edges))]
    records=set()
    paths=[]
    for (x,y),d in zip(edges,details):
        g,internal,p=piece(d)
        idx=[x,*range(len(adj),len(adj)+len(g)-2),y]
        adj.extend(set() for _ in range(len(g)-2))
        for i,ns in enumerate(g):
            for j in ns:
                assert idx[j] not in adj[idx[i]]
                adj[idx[i]].add(idx[j])
        records |= internal
        paths.append(p)
    for ids in cycles:
        for t in product(*(paths[i] for i in ids)):
            records.add(sum(t))
    actual=set.union(*brute(adj))
    assert records==actual,(edges,details,records,actual)

def main():
    shapes=[
        ([(0,1),(0,1),(0,1)], [(0,1),(1,2),(0,2)]),
        ([(0,1),(1,2),(2,3),(3,0)], [(0,1,2,3)]),
        ([(0,1),(0,1),(0,2),(0,2)], [(0,1),(2,3)]),
        ([(0,1),(0,1),(1,2),(2,3),(2,3)], [(0,1),(3,4)]),
        (list(combinations(range(4),2)),[(0,1,3),(0,2,4),(1,2,5),(3,4,5),
                                        (0,3,5,2),(0,4,5,1),(1,3,4,2)])]
    for edges,cycles in shapes:
        opts=[2,((1,),(1,)),((1,),(2,)),((1,1),(1,2))]
        count=0
        for ds in product(*(opts if any(i in c for c in cycles) else [1,2]
                             for i in range(len(edges)))):
            compare(edges,ds,cycles)
            count+=1
        print(edges,count,flush=True)

if __name__=="__main__":
    main()
