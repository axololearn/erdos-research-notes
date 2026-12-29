"""Second implementation of the local prism census, sharing nauty but not the masks."""
from itertools import combinations,permutations
import subprocess,sys

def read_graph(line):
    n=ord(line[0])-63
    stream=''.join(format(ord(c)-63,'06b') for c in line[1:])
    N=[set() for _ in range(n)]
    for flag,(j,i) in zip(stream,((j,i) for j in range(n) for i in range(j))):
        if flag=='1':
            N[i].add(j)
            N[j].add(i)
    return N

def choices(N):
    n=len(N)
    V=set(range(n))
    degree=list(map(len,N))
    if max(degree)>5:return
    tri=[{i,j,k} for i,j,k in combinations(V,3) if j in N[i] and i in N[k] and k in N[j]]
    if 3*len(tri)!=len(set().union(*tri)):return
    if any(any(degree[v] not in (2,3,4) for v in T) or sum(degree[v] for v in T)>10 for T in tri):return
    bare=[{i,j} for i,j in combinations(V,2) if i in N[j] and N[i].isdisjoint(N[j])]
    twin=[e for e in bare if all(degree[v]==1 for v in e)]
    def indep(A):
        if not A:
            yield set()
            return
        a=min(A)
        yield from indep(A-{a})
        for S in indep(A-{a}-N[a]):yield S|{a}
    independent=list(indep(V))
    hit=[S for S in independent if all(S&T for T in tri+bare)]
    for m in (3,4):
        for slots in combinations(V,m):
            P=set(slots)
            if any(not (e&P) for e in twin):continue
            def adjusted(T):return [degree[i]+(i in P) for i in T]
            if any(not all(v in (3,4) for v in adjusted(T)) or sum(adjusted(T))>10 for T in tri):continue
            act=n-m
            if m==3: variants=[(None,None,False)]
            else: variants=[(g,e,True) for g in P for e in P-{g}-N[g]]
            if m==3 and n<8:variants.extend((g,None,True) for g in P)
            for g,e,double in variants:
                ports=P-{e}
                groups=[{g,e}-{None}] if double else []
                groups.extend({j} for j in sorted(ports-{g}))
                if any(all(not (G&S) or G<=S for G in groups) and sum(not bool(S&G) for G in groups)<=1 for S in hit):
                    continue
                cost=act+2*sum(degree[v]-1 for v in ports)+(degree[e] if e is not None else 0)
                vals=[]
                for G in groups:
                    xs=V-P-set().union(*(N[u] for u in G))
                    vals.append(max(len(S) for S in independent if S<=xs))
                if max(vals)>3:continue
                centre=(not double and not act and bool(tri))
                yield double,centre,act,cost,vals

def solve(configs,p):
    dp={((0,0,0,0),0,False):0}
    base=[31]*4 if p==0 else [32]*4
    if p==1:base[3]=31
    fee={31:95,32:104,33:118,34:129}
    for i in range(4):
        nxt={}
        double=(p==2 and i>=2)
        deficient=(p==1 and i==3)
        rem=sorted(set(range(4))-{i})
        if double:rem=rem[::-1]
        for (cen,a,l),cost in configs[double].items():
            if deficient and a>4:continue
            for (z,total,c),w in dp.items():
                r=list(z)
                for x,y in zip(rem,l):r[x]+=y
                if max(x+y for x,y in zip(base,r))>34:continue
                key=(tuple(r),total+a,c or cen and not deficient)
                nxt[key]=min(nxt.get(key,10**6),w+cost+a*deficient)
        dp=nxt
    def price(x):return sum(fee[b+y]-fee[b]-8*y for b,y in zip(base,x))
    out=[(c,a,price(z)+w) for (z,a,c),w in dp.items()]
    bound=[46,36,38][p]
    return min(w for c,a,w in out if not c),min(w for c,a,w in out if c and a>=[8,8,6][p]),max(a for c,a,w in out if w<=bound)

def main():
    cfg=[{},{}]
    for n in range(3,9):
        for line in subprocess.check_output([sys.argv[1],'-qd1',str(n)],text=True).splitlines():
            for d,c,a,w,l in choices(read_graph(line)):
                for t in permutations(l[1:] if d else l):
                    key=(c,a,((l[0],)+t if d else t))
                    cfg[d][key]=min(cfg[d].get(key,1000),w)
    for i in range(3):print(i,solve(cfg,i))

if __name__=='__main__':main()
