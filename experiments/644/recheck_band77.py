"""Independent check of 77/100 by exact vertex enumeration and dual pricing.

Needs Python 3.10+ and z3-solver. This is a separate encoding, not a formal proof of Z3.
"""
from pathlib import Path
if not __debug__:
    raise RuntimeError("Assertions must be enabled")
import json, math, itertools
from fractions import Fraction as F
import z3
z3.set_param('smt.arith.solver',2)
name="band77_masks.json"
d=json.loads(Path(__file__).with_name(name).read_text())
T=F(77,100)
assert len(d["static"])==26 and list(map(len,d["adaptive"]))==[5,0,6,7,4,2]
def masks(p):
    assert len(p)==3 and all(p)
    assert all(type(m) is int and 1<=m<32 for col in p for m in col)
    for i,j in itertools.combinations(range(3),2):
        assert all(a&b for a in p[i] for b in p[j])
    return p+[[q for q in range(32) if all(q&a for a in col)] for col in p]
def gauss(A):
    A=[list(map(F,row)) for row in A]
    k=0
    for i in range(len(A[0])-1):
        l=next((l for l in range(k,len(A)) if A[l][i]),None)
        if l is None:continue
        A[k],A[l]=A[l],A[k]
        A[k]=[a/A[k][i] for a in A[k]]
        for j in range(len(A)):
            if k!=j:
                A[j]=[a-A[j][i]*b for a,b in zip(A[j],A[k])]
        k+=1
    return k,[-r[-1] for r in A]
def vertices(cuts):
    assert all(len(v)==4 and all(type(t) is int for t in v) for v in cuts)
    rows=[[0,0,-1,0],[0,-1,1,0],[-1,1,0,0],[1,1,0,-1]]+cuts
    points=set()
    for C in itertools.combinations(rows,3):
        k,p=gauss(C)
        if k==3 and all(a*p[0]+b*p[1]+c*p[2]+d<=0 for a,b,c,d in rows):
            points.add(tuple(p))
    return points
def masses(x,y,z):
    return [x,y,z,1-z-y,1-z-x,1-x-y]
def static():
    total=0
    sizes=[]
    for P,cuts in d['static']:
        M=masks(P)
        prices=z3.Reals('p q r s t')
        h=z3.Reals('a b c d e f')
        S=z3.Solver()
        S.add(*[x>=0 for x in prices])
        S.add(sum(prices)==1)
        for v,options in zip(h,M):
            for mask in options:
                S.add(v<=sum(x for i,x in enumerate(prices) if mask&(1<<i)))
        V=vertices(cuts)
        assert V
        sizes.append(len(V))
        for point in V:
            S.push()
            S.add(sum(a*b for a,b in zip(masses(*point),h))>T)
            assert S.check()==z3.unsat
            S.pop()
            total+=1
    print('dual static',total,sizes,flush=True)
def prices():
    W=list(itertools.product(range(-1,2),repeat=4))
    R=[]
    # Primitive directions have entries <= 4 by the determinant bound
    # for 3x3 signed matrices. Test all orthogonality ranks directly.
    for w in itertools.product(range(5),repeat=4):
        if math.gcd(*w)!=1:continue
        A=[v+(0,) for v in W if sum(s*t for s,t in zip(w,v))==0]
        if gauss(A)[0]>=3:R.append(w)
    print('rays',len(R),flush=True)
    return R
def failure(P, m, r,R):
    M=masks(P)
    M=M+[[v for v in S if v%2==0] for S in M]
    sizes=[a-b for a,b in zip(m,r)]+r
    choices=[z>0 for z,S in zip(sizes,M) if not S]
    B=set()
    for w in R:
        lower=lambda v:sum(f for i,f in enumerate(w) if v&(2<<i))
        B.add(tuple(min([lower(v) for v in S] or [0]) for S in M)+(sum(w),))
    for b in B:
        choices.append(sum(e*a for e,a in zip(b,sizes))>T*b[-1])
    return z3.Or(*choices)
def adaptive(R):
    for k,(lo,hi,L,U) in enumerate([(250,390,0,0),(390,450,250,390),(190,250,250,450),(450,540,250,450),(150,190,190,540),(540,595,150,540)]):
        S=z3.Solver()
        x,y,z=z3.Reals('x y z')
        S.add(0<=z,z<=y,y<=x,x+y<=1)
        # Work with unsorted side intersections b,c in the six possible assignments.
        triples=[]
        for a,b,c in itertools.permutations((x,y,z)):
            if k==1:
                shape=z3.And(100*b<=39,100*(a+c)<=84)
            else:
                shape=z3.And(100*a+200*b<=123,100*a+200*c<=123)
            triples.append(z3.And(1000*a>=lo,1000*a<=hi,shape))
        S.add(z3.Or(*triples))
        for p,cuts in d['static']:
            S.add(z3.Not(z3.And(*[a*x+b*y+c*z+e<=0 for a,b,c,e in cuts])))
        for w in (x,y,z):
            S.add(z3.Not(z3.And(1000*w>L,1000*w<U)))
        m=masses(x,y,z)
        answers={}
        for j in set(j for j,p in d['adaptive'][k]):
            a,b,c,e,f,g=z3.Reals(' '.join('r%d_%d'%(j,i) for i in range(6)))
            r=answers[j]=[a,b,c,e,f,g]
            for w,v in zip(r,m):S.add(w>=0,w<=v)
            S.add(sum(r)<=1)
            for w in (a+b+g,a+c+f,b+c+e):
                S.add(z3.Not(z3.And(1000*w>L,1000*w<U)))
            if j==0:order=[1,2,0,3]
            if j==1:order=[0,2,1,4]
            if j==2:order=[0,1,2,5]
            if j in [0,1,2]:
                for p,l in enumerate(order):
                    S.add(z3.Implies(r[l]>0, r[l]+T<=sum(m[i] for i in order[:p+1])))
            else:
                assert j==3 and k==5
                S.add(b==0,c==0,1000*a<=245,1000*(e+T-1-x)<=-245)
        for j,P in d['adaptive'][k]:
            S.add(failure(P,m,answers[j],R))
        status=S.check()
        print('stage',k,len(d['adaptive'][k]),status,flush=True)
        assert status==z3.unsat
if __name__=='__main__':
    static()
    adaptive(prices())
