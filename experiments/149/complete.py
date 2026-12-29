"""Saturated centres spanning K_(r,s), disjoint sets of other neighbours."""
from cliques import loss
from itertools import product,combinations
from collections import Counter
from fractions import Fraction
from functools import cache

def incompatible(a,b):
    return a & ~b and b & ~a

def sides(d,r,p):
    def gen(x,D):
        if x==r:
            yield D
            return
        sig=sorted(D)
        hi=1<<x
        for use in product(*(range(1+min(p,D[u])) for u in sig)):
            if sum(use)>p:continue
            E=Counter()
            for u,k in zip(sig,use):
                if k:E[u+hi]=k
                if D[u]>k:E[u]=D[u]-k
            if p>sum(use):E[hi]=p-sum(use)
            if all(u.bit_count()+sum(v for z,v in E.items() if incompatible(u,z))<=d for u in E):
                yield from gen(x+1,E)
    yield from gen(0,Counter())

@cache
def u(d,l):
    k=5*d*d//4
    delta=2*d*(d-1)
    if delta-l<k:return Fraction(0)
    return Fraction(3,9*(k//2)+3*(k%2)-3*(delta-l)-1)

@cache
def side(d,r,s):
    n=r+s
    opt={}
    cnt=0
    for D in sides(d,r,d-s):
        cnt+=1
        b=list(D.elements())
        G=[set() for _ in range(n+len(b))]
        def edge(i,j):
            G[i].add(j)
            G[j].add(i)
        for i in range(r):
            for j in range(s):edge(i,r+j)
        red=[]
        for j,t in enumerate(b):
            for i in range(r):
                if (t>>i)&1:
                    edge(i,n+j)
                    red.append((i,n+j))
            for k in range(j):
                if incompatible(t,b[k]):edge(n+k,n+j)
        base=tuple(sorted(loss(G,d,(i,r))-(r-1)*(s-1) for i in range(r)))
        L=Counter(loss(G,d,e) for e in red)
        W=sum(u(d,a)*b for a,b in L.items())
        if base not in opt or opt[base][0]<W:opt[base]=(W,L,sorted(b))
    # discard instances dominated for any choice of the opposite side
    best={}
    for a in sorted(opt,key=lambda m:-opt[m][0]):
        if not any(all(i<=j for i,j in zip(b,a)) for b in best):
            best[a]=opt[a]
    return cnt,best

if __name__=='__main__':
    for d in (5,6):
        for r in range(1,d+1):
            for s in range(r,d+1):
                a,A=side(d,r,s)
                b,B=side(d,s,r)
                Z=max((W+T+sum(u(d,(r-1)*(s-1)+x+y) for x in X for y in Y),X,Y)
                    for X,(W,_,_) in A.items() for Y,(T,_,_) in B.items())
                W,X,Y=Z
                print(d,r,s,a,b,len(A),len(B),round(float(W),6),'*' if W>2 else '-',
                      (A[X][2],B[Y][2]) if W>2 else 'ok',flush=True)
