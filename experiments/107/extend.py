"""Try adding two points to A in any realization, allowing at most two heptagons."""
from itertools import combinations as C, product
from seam import A, points
P=sorted(points(A))
n=len(P)
assert n==30 and len({x for x,y in P})==n
V={}
def var(*key):
    if key not in V: V[key]=len(V)+1
    return V[key]
F=[]
def add(*cla):F.append(cla)
old=range(n)
new=(n,n+1)
def ori(a,b,c):
    x,y=P[a]
    i,j=P[b]
    u,v=P[c]
    det=(i-x)*(v-y)-(j-y)*(u-x)
    assert det
    return 1 if det>0 else -1
def sym(a,b,c):
    t=tuple(sorted((a,b,c)))
    assert t[-1]>=n
    return var(*t) * (-1)**((a>b)+(b>c)+(a>c))
def omit(i):return var("omit",i)
for i in old:add(-omit(i))
for a,b in C(old,2):add(-omit(a),-omit(b))

# Radial monotonicity after orienting every ray towards increasing initial x.
for a in old:
    for b,c in C([i for i in old if i!=a],2):
        sb=1 if b>a else -1
        sc=1 if c>a else -1
        for k in new:
            x,y=sb*sym(a,b,k),sc*sym(a,c,k)
            if sb*sc*ori(a,b,c)<0:x,y=y,x
            d=var("dir",a,k)
            add(omit(a),omit(b),omit(c),-d,-x,y)
            add(omit(a),omit(b),omit(c),d,x,-y)

def parity(t,r):
    # Positive literal for nonconvex. r is the product of known signs.
    bad=var("bad",*t)
    entries=[sym(*v) for v in C(t,3) if v[-1]>=n]
    for s in product((-1,1),repeat=len(entries)):
        prod=r
        for u in s:prod*=u
        add(*(-u*v for u,v in zip(s,entries)),-prod*bad)
    return bad
for a,b,c in C(old,3):
    for i in new:
        parity((a,b,c,i),ori(a,b,c))
        q=[sym(a,b,i),sym(b,c,i),sym(c,a,i)]
        add(omit(a),omit(b),omit(c),*(ori(a,b,c)*z for z in q))
for a,b in C(old,2):
    parity((a,b,*new),1)

# Determinant identities on three old points and two added ones.
def relation(q):
    dropped=[omit(i) for i in q if i<n]
    for u in q:
        a,b,c,d=[i for i in q if i!=u]
        def pair(i,j,k,l):
            x=tuple(sorted((u,i,j)))
            y=tuple(sorted((u,k,l)))
            if x[-1]<n:return ori(u,i,j)*sym(u,k,l)
            if y[-1]<n:return ori(u,k,l)*sym(u,i,j)
            v,w=sym(u,i,j),sym(u,k,l)
            z=var("xor",v,w)
            if z==len(V):
                for p,r in product((-1,1),repeat=2):
                    add(-p*v,-r*w,p*r*z)
            return z
        r=(pair(a,b,c,d),-pair(a,c,b,d),pair(a,d,b,c))
        add(*dropped,*r)
        add(*dropped,*(-x for x in r))
for a,b,c in C(old,3):
    relation((a,b,c,*new))
for a,b in C(old,2):
    t=(a,b,*new)
    for p in (-1,1):
        add(omit(a),omit(b),*(p*(-1)**i*sym(*r) for i,r in enumerate(C(t,3))))

bad=[]
# A convex heptagon with one or two newcomers forces its indicator.
def walk(S,remain):
    if len(S)>=5:
        for R in C(new,7-len(S)):
            bad.append(var("hex",*S,*R))
            add(bad[-1],*(omit(x) for x in S),*(var("bad",*t) for t in C(S+R,4) if t[-1]>=n))
        if len(S)==6:return
    for k,x in enumerate(remain):
        if all(ori(a,b,c)*ori(a,b,x)*ori(a,c,x)*ori(b,c,x)>0 for a,b,c in C(S,3)):
            walk(S+(x,),remain[k+1:])
walk((),list(old))
k=2
def prefix(i,j):return var('sum',i,j)
for i,z in enumerate(bad):
    add(-z,prefix(i,1))
    if i:
        for j in range(1,min(k,i)+1):
            add(-prefix(i-1,j),prefix(i,j))
            if j<k:add(-prefix(i-1,j),-z,prefix(i,j+1))
            else:add(-prefix(i-1,j),-z)
print("p cnf",len(V),len(F))
for t in F:print(*t,0)
