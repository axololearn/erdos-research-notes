"""Second dual test, with 36 separate rational checks. Run from the project root."""
if not __debug__:
    raise RuntimeError('Use Python without -O')
from itertools import combinations, combinations_with_replacement, permutations, product
from fractions import Fraction as F
from json import load
from math import gcd
def reduce_matrix(rows,ncols):
    A = [[F(i) for i in row] for row in rows]
    k = 0
    for j in range(ncols):
        pivot = next((i for i in range(k,len(A)) if A[i][j]),None)
        if pivot is None: continue
        A[pivot],A[k] = A[k],A[pivot]
        A[k] = [v/A[k][j] for v in A[k]]
        for i in range(len(A)):
            if i != k and A[i][j]:
                h=A[i][j]
                A[i]=[v-h*w for v,w in zip(A[i],A[k])]
        k+=1
    return k,A
def rays(n,cap):
    W=[a for a in product((-1,0,1),repeat=n) if a>(0,)*n]
    for t in combinations_with_replacement(range(cap+1),n):
        if gcd(*t)!=1: continue
        if n==5:
            x,y,z,u,v=t
            rows=[a for a in W if a[0]*x+a[1]*y+a[2]*z+a[3]*u+a[4]*v==0]
        else:
            rows=[a for a in W if sum(b*c for b,c in zip(a,t))==0]
        if len(rows)<n-1: continue
        k,_=reduce_matrix(rows,n)
        if k==n-1: yield from set(permutations(t))

R=list(rays(5,16))
print("R5",len(R),"R4",len(list(rays(4,5))),flush=True)
def cell(cuts):
    cs=cuts+[[-1,1,0,0],[0,-1,1,0],[0,0,-1,0],[1,1,0,-1]]
    pts=set()
    for triple in combinations(cs,3):
        k,A=reduce_matrix(triple,3)
        if k!=3: continue
        x,y,z=(-r[3] for r in A)
        if all(a*x+b*y+c*z+d<=0 for a,b,c,d in cs):
            pts.add((x,y,z))
    assert len(pts)>0
    return pts
def cost(m,w): return sum(w[i] for i in range(5) if (m>>i)&1)
def check(p,cuts):
    assert all(a&b for x,y in combinations(p,2) for a in x for b in y)
    lists=p+[[m for m in range(1,32) if all(m&b for b in row)] for row in p]
    tests=set()
    for w in R:
        tests.add((sum(w),*(min(cost(m,w) for m in row) for row in lists)))
    vs=cell(cuts)
    for x,y,z in vs:
        sizes=[x,y,z,1-y-z,1-x-z,1-x-y]
        for den,*coeff in tests:
            assert 100*sum(a*b for a,b in zip(sizes,coeff))<=77*den
    return len(vs)
with open("experiments/644/band77_masks.json") as inp:
    print("Vertices",sum(check(p,cuts) for p,cuts in load(inp)["static"]))

import z3 as z3
with open('experiments/644/band77_masks.json') as inp:
    rules=load(inp)
R=list(rays(4,5))
for sid,((lo,hi,a,b),tests) in enumerate(zip([(250,390,0,0),(390,450,250,390),(190,250,250,450),(450,540,250,450),(150,190,190,540),(540,595,150,540)],rules['adaptive'],strict=True)):
    S=z3.Solver()
    x,y,z=z3.Reals('X Y Z')
    P=[x,y,z]
    S.add(z>=0,y>=z,x>=y,x+y<=1000)
    for t in P:S.add(z3.Or(t<=a,t>=b))
    for _,cs in rules['static']:
        S.add(z3.Not(z3.And(*[i*x+j*y+k*z+1000*l<=0 for i,j,k,l in cs])))
    M=P+[1000-y-z,1000-x-z,1000-x-y]
    ans={}
    for u,p in tests:
        if u not in ans:
            r=[z3.Real('r%d_%d'%(u,j)) for j in range(6)]
            S.add(sum(r)<=1000)
            for A,B in zip(M,r): S.add(B>=0,B<=A)
            for j in range(3):
                hit=r[3+j]+r[(j+1)%3]+r[(j+2)%3]
                S.add(z3.Or(hit<=a,hit>=b))
            if u==3:S.add(r[1]+r[2]==0,r[0]<=245,r[3]<=x-15)
            else:
                cnt=770
                for h in ([1,2,0,3],[0,2,1,4],[0,1,2,5])[u]:
                    f=M[h]-cnt
                    S.add(r[h]<=z3.If(f<=0,0,f))
                    cnt-=M[h]
            ans[u]=r
        r=ans[u]
        assert all(i&j for A,B in combinations(p,2) for i in A for j in B)
        C=p+[[i for i in range(1,32) if all(i&j for j in cls)] for cls in p]
        D=C+[[i for i in A if i%2==0] for A in C]
        mass=[m-t for m,t in zip(M,r)]+r
        fs=[m>0 for m,cls in zip(mass,D) if not cls]
        for w in R:
            def val(mask): return sum(v for j,v in enumerate(w,1) if mask & (1<<j))
            fs.append(sum(m*min(map(val,cls)) for m,cls in zip(mass,D) if cls)>770*sum(w))
        S.add(z3.Or(*fs))
    for d,u,v in permutations(P):
        S.push()
        S.add(lo<=d,d<=hi)
        if sid==1:S.add(u<=390,v<=840-d)
        else:S.add(2*u<=1230-d,2*v<=1230-d)
        assert S.check()==z3.unsat
        S.pop()
    print(lo,hi,'OK',flush=True)

