"""The bounded degree case for three disjoint triples on any number of vertices."""
from itertools import combinations,permutations,product
from collections import Counter
from triples import families,union

def types():
    T=set()
    for F in families(4,True):
        S=union(e for a,e in F).bit_length()
        if not F: T.add(()); continue
        U=[]
        for p in permutations(range(S)):
            cols=[]
            for a in range(3):
                cols.append(tuple(sorted(sum(1<<p[i] for i in range(S) if e>>i&1) for j,e in F if a==j)))
            U.append(tuple((a,e) for a,E in enumerate(sorted(cols,reverse=True)) for e in E))
        T.add(min(U))
    for k in (3,4,5):
        T.add(tuple((0,3<<(2*i)) for i in range(k)))
    return sorted((union(e for a,e in F).bit_length(),F) for F in T)

def shift(F,p):
    return tuple((a,sum(1<<p[i] for i in range(len(p)) if e>>i&1)) for a,e in F)

def merge(u,v):
    for m in range(u+1):
        for s in combinations(range(v),m):
            for t in permutations(range(u),m):
                a=dict(zip(s,t));j=u
                for i in range(v):
                    if i not in a:
                        a[i]=j;j+=1
                yield tuple(a[i] for i in range(v)),j

def valid(T,q):
    if any((p&q).bit_count()>=2 for p in T):return False
    if any(sum(int(p>>i&1) for p in T)>=6 for i in range(q.bit_length()) if q>>i&1):return False
    R=[p for p in T if not p&q]
    return all(u&v for u,v in combinations(R,2))

def grow(T,C,N):
    if len(T)==16:raise ValueError(T)
    if len(T)+len(C)<16:return
    for z in range(6,N+1):
        q=C[0]|(1<<z)
        if valid(T,q):
            grow(T+[q], C[1:], max(N,z+1))
    grow(T,C[1:],N)

def check():
    R=types()
    print("arms",len(R))
    counts=Counter()
    for i,(u,X) in enumerate(R):
        for v,Y in R[i:]:
            if len(X)+len(Y)<5:continue
            if u>=6 and v>=8:continue
            counts[u,v]+=1
            for p,n in merge(u,v):
                Z=shift(Y,p)
                if any(e==f for _,e in X for _,f in Z):continue
                T=[7,56]+[(1<<a)|(e<<6) for a,e in X]+[(8<<a)|(e<<6) for a,e in Z]
                C=[(1<<x)|(8<<y) for x,y in product(range(3),repeat=2)]
                N=n+6
                C=[c for c in C if any(valid(T,c|1<<z) for z in range(6,N+1))]
                if len(T)+len(C)>=16:
                    grow(T,C,N)
    print("relative supports",sum(counts.values()))
    print("no 16 triples with maximum degree 6 and no three disjoint")

witnesses={
 6:[],
 7:[19,37,73],
 8:[37,70,42,137,81,146],
 9:[73,138,268,82,145,100,289],
 10:[19,140,276,536,161,194,290,548,321],
 11:[35,69,134,265,529,1048,1060,1090,400,648,1153],
 12:[67,133,262,521,1041,2072,2116,2178,784,1288,2305],
 13:[131,140,261,521,1041,2081,4144,1184,2192,4288,4360,4612],
 14:[515,524,1029,2057,4113,4192,8225,16449,8768,16928,5128,6148,4736]}

def small():
    from triples import search
    for v,W in witnesses.items():
        n=v-6 if v<14 else 9
        T=W+[7<<n,56<<n]
        if union(T).bit_count()>v or any(e.bit_count()!=3 for e in T):
            raise ValueError("support")
        if any((e&f).bit_count()>1 for e,f in combinations(T,2)):
            raise ValueError("codegree")
        if any(not (a&b or a&c or b&c) for a,b,c in combinations(T,3)):
            raise ValueError("three disjoint")
        print("witness",v,len(T))
        if v<14:
            search(n,len(T))

if __name__=='__main__':
    check()
    small()
