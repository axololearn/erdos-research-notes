"""Study candidate marked four-cliques all of whose vertices are necessary for red covering."""
from itertools import combinations, combinations_with_replacement as combrep, permutations, product
from collections import Counter,defaultdict
from functools import lru_cache
A=(1,2,4,8)
P=tuple(sum(c) for c in combinations(A,2))
T=tuple(15-x for x in A)
price={31:95,32:104,33:118,34:129,35:140}
maps=[[sum(y for x,y in zip(A,p) if x&m) for m in range(16)] for p in permutations(A)]
def signatures(S):
    for a,b in combinations(A,2):
        if not any(m&a and m&b for m in S) and not (15-a in S and 15-b in S):return False
    for a in A:
        if len({tuple(m for m in S if m&a and m&b) for b in A if b!=a})!=3:return False
    return True
def rows():
    for W in range(6,9):
        for t in range(1+W//2):
            for tset,pset in product(combrep(T,t),combrep(P,W-2*t)):
                S=tuple(sorted(tset+pset))
                if not signatures(S):continue
                if any(tuple(sorted(p[m] for m in S))<S for p in maps):continue
                stab=[p for p in maps if tuple(sorted(p[m] for m in S))==S]
                for d in product(range(9-W),repeat=4):
                    z=17+W+sum(d)
                    if z>25:continue
                    if any(tuple(d[A.index(p[i])] for i in A)<d for p in stab):continue
                    if any(sum(bool(m&i) for m in S)>8-di for i,di in zip(A,d)):continue
                    yield z,S,d

def base(z,S,d):
    W=sum(m.bit_count()-1 for m in S)
    t=sum(m in T for m in S)
    budget=14*z+16*W-8*t+t
    for i,di in zip(A,d):
        r=z+8-di
        b=8-di-sum(bool(m&i) for m in S)
        budget+=(1+di)*b-price[r]
    return budget
def show(S):
    return ''.join('%x'%m for m in S)

if __name__=='__main__':
    c=Counter()
    for z,S,d in rows():
        b=base(z,S,d)
        ts=sum(m in T for m in S)
        m=sum(max(0,5-sum(bool(i&v) for v in S))*(1+di) for i,di in zip(A,d))
        if b>=m:
            c[z,ts]+=1
            if z<25: print(z,show(S),d,b-m)
    print(c)
def roles(S,i):
    def part(p):return tuple(sorted(p[m]-1 for m in S if m&i))
    p=min((p for p in maps if p[i]==1),key=part)
    return show(part(p)),p

def shapes():
    R=set()
    for z,S,d in rows():
        m=sum(max(0,5-sum(bool(i&v) for v in S))*(1+di) for i,di in zip(A,d))
        if base(z,S,d)<m:continue
        for i in A:
            r,p=roles(S,i)
            R.add(r)
    return sorted(R)

def read(path):
    D=defaultdict(list)
    for l in open(path):
        key,*rest=l.split()
        D[key].append(tuple(map(int,rest)))
    return D
def bounds(z,S,d,D):
    r=[z+8-di for di in d]
    dp={(0,0,0,0):0}
    for i,di in zip(A,d):
        mask,p=roles(S,i)
        b=8-di
        options={}
        for deg,s,x,y,z1,t,c in D[mask]:
            if deg>36-z-b or t>b:continue
            inc=[0,x,y,z1]
            add=tuple(inc[A.index(p[j])] for j in A)
            cost=c+s*(1+di)
            options[add]=min(options.get(add,999),cost)
        new={}
        for k,cost in options.items():
            for q,v in dp.items():
                s=tuple(x+y for x,y in zip(k,q))
                if all(x+j<=34 for x,j in zip(s,r)):
                    new[s]=min(new.get(s,999),cost+v)
        dp=new
    opt=min((v+sum(price[x+j]-price[j]-8*x for x,j in zip(s,r)) for s,v in dp.items()),default=9999)
    return base(z,S,d)+8*sum(m in T for m in S)-opt
