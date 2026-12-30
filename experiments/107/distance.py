"""CNF for partial ordered agreement with a 32-point chirotope."""
from itertools import combinations as choose
import sys
n = 33
P=sorted(tuple(map(int,s.split())) for s in open(sys.argv[1]))
k=int(sys.argv[2])
mode=sys.argv[3]
assert len(P)==n-1 and len(set(x for x,_ in P))==n-1
V={}
def x(*key):
    if key not in V: V[key]=len(V)+1
    return V[key]
C=[]
def add(*row):C.append(row)
for i,j,h,l in choose(range(n),4):
    a,b,c,d=x(i,j,h),x(i,j,l),x(i,h,l),x(j,h,l)
    for r,s,t in choose((a,b,c,d),3):
        add(-r,s,-t)
        add(r,-s,t)
def chain(i,j,l,r,t):return x("end",i,j,l,r,t)
def pair(i,j,r,t):return x("pair",i,j,r,t)
for i,j,l in choose(range(n),3):
    for t in (-1,1):
        add(-t*x(i,j,l),chain(i,j,l,3,t))
        for r in range(3,min(6,j-i+2)+1):
            add(-chain(i,j,l,r,t), pair(i,l,r,t))
        add(-chain(i,j,l,6,t),-pair(i,l,3,-t))
for i,j,l,h in choose(range(n),4):
    for t in (-1,1):
        for r in range(3,min(6,j-i+2)+1):
            z=[-chain(i,j,l,r,t),-t*x(j,l,h)]
            if r<6:z.append(chain(i,l,h,r+1,t))
            add(*z)
for i,j in choose(range(n),2):
    for r in range(3,7):
        add(-pair(i,j,r,-1),-pair(i,j,9-r,1))
def given(i,j,l):
    a,b,c=P[i],P[j],P[l]
    d=(b[0]-a[0])*(c[1]-a[1])-(c[0]-a[0])*(b[1]-a[1])
    assert d
    return 1 if d>0 else -1
def cap(vals,k):
    for i,w in enumerate(vals):
        add(-w,x('sum',i,1))
        for r in range(1,min(k+1,i)+1):
            add(-x('sum',i-1,r),x('sum',i,r))
            if r<=k:add(-w,-x('sum',i-1,r),x('sum',i,r+1))
    add(-x('sum',len(vals)-1,k+1))
if mode in ('label','triple'):
    for i in range(n-2):
        add(-x('gap',i),x('gap',i+1))
    for i,j,l in choose(range(n-1),3):
        e=[x('bad',t) for t in (i,j,l)] if mode=='label' else [x('bad',i,j,l)]
        for r,s,t in ((0,0,0),(0,0,1),(0,1,1),(1,1,1)):
            add(*e,(1-2*r)*x('gap',i),(1-2*s)*x('gap',j),(1-2*t)*x('gap',l),
                given(i,j,l)*x(i+r,j+s,l+t))
    cap([v for key,v in V.items() if key[0]=='bad'],k)
else:
    assert mode=='free'
    for i in range(n-1):
        add(x('bad',i),*(x('map',i,j) for j in range(max(0,i-k),min(n,i+k+2))))
    for i,j in choose(range(n-1),2):
        for r in range(max(0,i-k),min(n,i+k+2)):
            for s in range(max(0,j-k),min(n,j+k+2)):
                if s<=r:add(-x('map',i,r),-x('map',j,s))
    for i,j,l in choose(range(n-1),3):
        for a in range(max(0,i-k),min(n,i+k+2)):
            for b in range(max(a+1,j-k),min(n,j+k+2)):
                for c in range(max(b+1,l-k),min(n,l+k+2)):
                    add(-x('map',i,a),-x('map',j,b),-x('map',l,c),given(i,j,l)*x(a,b,c))
    cap([x('bad',i) for i in range(n-1)],k)
print('p cnf',len(V),len(C))
for row in C:print(*row,0)
