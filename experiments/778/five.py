"""Test a sufficient pairing certificate on five fixed exterior vertices."""
from itertools import combinations
def pairs():
    for a in range(5):
        b,c,d,f=[i for i in range(5) if i!=a]
        for i,j,k in ((c,d,f),(d,c,f),(f,c,d)):
            yield ((b,i),(j,k),a)

def proof(R,B):
    n=max(5,max(max(e) for e in R|B)+1)
    n+=n%2==0 # total n odd
    edges=[e for e in combinations(range(n),2) if e[0]<5]
    for P,Q,a in pairs():
        group=lambda z:0 if z in P else 1 if z in Q else 2 if z==a else z-2
        cap=[0,0,2]+[1]*(n-5)
        odd=set()
        for e in edges:
            i,j=sorted(map(group,e))
            if e in R or e in B:
                t=1 if e in B else -1
                cap[i]+=t;cap[j]+=t
            else:
                odd.symmetric_difference_update([(i,j)])
        if min(cap)<0:continue
        if len(odd)%2:odd.add(())
        def solve(U,cap):
            if not U:return []
            e=U[0]
            for j,f in enumerate(U[1:],1):
                c=[x-abs(e.count(i)-f.count(i)) for i,x in enumerate(cap)]
                if min(c)<0:continue
                ans=solve(U[1:j]+U[j+1:],c)
                if ans is not None:return [(e,f)]+ans
        ret=solve(tuple(sorted(odd)),cap)
        if ret is not None:return P,Q,a,ret

def blue(R,B):
    n=max(5,max(max(e) for e in R|B)+1)
    for e in combinations(range(n+1),2):
        if e[0]>=5 or e in R|B:continue
        p=proof(R,B|{e})
        if p is not None:yield e,p
if __name__=='__main__':
    R={(0,1),(2,3)};B={(0,2)}
    for e in combinations(range(6),2):
        if e in R|B:continue
        print(e,next(blue(R|{e},B),None))
def adapt(R,B,core=frozenset()):
    pts=set().union(*R,*B)
    for j in range(min(5,len(pts-core)),-1,-1):
        for X in combinations(sorted(pts-core),j):
            if not all(set(e)&set(X) for e in R|B): continue
            k={z:i for i,z in enumerate(X)}
            k.update((z,i+5) for i,z in enumerate(sorted(pts-set(X))))
            def relabel(A):return {tuple(sorted(map(k.get,e))) for e in A}
            end=next(blue(relabel(R),relabel(B)),None)
            if end:return X,end
