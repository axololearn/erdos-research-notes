"""Upper bound on partial Steiner systems with no three disjoint triples."""
from itertools import combinations, product
from collections import Counter

def families(n, first):
    edges = [1 << a | 1 << b for a,b in combinations(range(n), 2)]
    yield ()
    for k in range(1, n//2+1):
        if first:
            roots = [tuple(3 << (2*i) for i in range(k))]
        else:
            roots = [x for x in combinations(edges,k) if
                     sum(x) == union(x)]
        for x in roots:
            yield tuple((0,e) for e in x)
            if k>2:
                continue
            ypool = [e for e in edges if e not in x and all(e&f for f in x)]
            for j in range(1,k+1):
                for y in combinations(ypool,j):
                    if union(y)!=sum(y):
                        continue
                    xy=tuple((0,e) for e in x)+tuple((1,e) for e in y)
                    yield xy
                    zpool=[e for e in ypool if e not in y and all(e&f for f in y)]
                    for s in range(1,j+1):
                        for z in combinations(zpool,s):
                            if sum(z)==union(z):
                                yield xy+tuple((2,e) for e in z)


def union(S):
    u=0
    for e in S:
        u |= e
    return u


def grows(C,k,T):
    if k==0:
        raise ValueError(T)
    if len(C)<k:
        return
    x,y,Z=C[0]
    for z in Z:
        q=x|y|z
        rest=[p for p in T if not p&q]
        if any(not u&v for u,v in combinations(rest,2)):
            continue
        D=[]
        for a,b,c in C[1:]:
            d = [m for m in c if not (m==z and (a==x or b==y))]
            if d:
                D.append((a,b,d))
        grows(D,k-1,T+[q])
    grows(C[1:],k,T)


def search(n,cap):
    A=list(families(n,True))
    B=list(families(n,False))
    print(n, len(A),len(B))
    possible=Counter()
    for X in A:
        for Y in B:
            if len(X)<len(Y) or len(X)+len(Y)+11<=cap:
                continue
            if any(e==f for _,e in X for _,f in Y):
                continue
            need = cap-1-len(X)-len(Y)
            choices=[]
            for x,y in product(range(3),repeat=2):
                allowed=[]
                for i in range(n):
                    bit=1<<i
                    if any(a==x and e&bit for a,e in X) or any(b==y and e&bit for b,e in Y):
                        continue
                    if any(x!=a and y!=b and not ((e|f)&bit or e&f) for a,e in X for b,f in Y):
                        continue
                    allowed.append(bit)
                if allowed:
                    choices.append((1<<(x+n),1<<(y+n+3),allowed))
            if len(choices)<need:
                continue
            possible[len(X),len(Y),need]+=1
            C=sorted(choices,key=lambda t:len(t[2]))
            T=[(1<<(n+a))|e for a,e in X]+[(1<<(n+3+a))|e for a,e in Y]
            grows(C,need,T)
    print(cap, sum(possible.values()), "searches without extension")

def colours():
    for t in range(36):
        r=t
        h=0
        while r>30:
            r-=4
            h+=1
        while r>17:
            r-=3
            h+=1
        def valid(a,b):
            return a<4 or (a<6 and b<=3) or b<=7-a
        best=max(h+a+b+(r-a-2*b)//3 for a in range(min(r,7)+1)
                 for b in range((r-a)//2+1) if valid(a,b))
        if best>15:
            raise ValueError((t,r,h,best))
    print("all 36 sizes at most 15")

if __name__=='__main__':
    search(6,13)
    search(9,17)
    colours()
