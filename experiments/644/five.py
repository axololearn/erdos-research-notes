"""Exact vertex check for the five-profile inequality, standard library only."""
from fractions import Fraction as Q
from itertools import product, combinations

H=Q(65,81)
Z=1-H
B=Q(1,65)
C=[Q(i,1000) for i in (1295,1295,2026,668,2677)]
W=[Q(0),Q(0),Q(0),Q(501,2000),Q(254,1000)]
BREAKS=(Q(0),2*Z,4*(1+2*Z)/11,H)
WALLS=((3,3,3,3,3,3*(3-2*H)),(1,1,1,1,1,3-H))
QUERY=tuple(tuple([3]*i+[4*i]+[0]*(4-i)+[4*i]) for i in range(1,5))

def g(x):
    if x<2*Z:return x
    return min(7*x/4+2*Z-1,4*Z-x)

def price(s):
    if s<3-2*H:return Q(0)
    if s<3-H:return (s+H-2)/2
    return (s-1)/2

def inner(row,x):
    return sum(a*b for a,b in zip(row,x))

def solve(fixed,rows):
    free=[i for i,x in enumerate(fixed) if x is None]
    k=len(free)
    a=[[Q(row[i]) for i in free]+
       [row[5]-sum(row[i]*x for i,x in enumerate(fixed) if x is not None)]
       for row in rows]
    assert len(a)==k
    for i in range(k):
        j=next((r for r in range(i,k) if a[r][i]),None)
        if j is None:return
        a[i],a[j]=a[j],a[i]
        div=a[i][i]
        a[i]=[t/div for t in a[i]]
        for j in range(k):
            if i==j or not a[j][i]:continue
            c=a[j][i]
            a[j]=[u-c*v for u,v in zip(a[j],a[i])]
    out=list(fixed)
    for i,j in enumerate(free):out[j]=a[i][-1]
    if min(out)<0 or max(out)>H:return
    if any(inner(r,out)>r[5] for r in QUERY):return
    return tuple(out)

def verify():
    assert 5*H-4==B*H
    assert 2*B*sum(C)+sum(W)==Q(97429,130000)<Q(3,4)
    assert all(g(x)+B*x>=0 for x in BREAKS)
    vertices=set()
    choices=0
    for fixed in product(BREAKS+(None,),repeat=5):
        for constraints in combinations(QUERY+WALLS,fixed.count(None)):
            choices+=1
            x=solve(fixed,constraints)
            if x is not None:vertices.add(x)
    print('systems',choices,'vertices',len(vertices))
    maxs=max(map(sum,vertices))
    assert maxs<3
    active=0
    best=None
    for x in vertices:
        s=sum(x)
        value=price(s)
        rhs=inner(W,x)+inner(C,[g(v)+B*v for v in x])
        assert value<=rhs,(x,s,value,rhs)
        if value:
            active+=1
            if best is None or rhs-value<best: best=rhs-value
    print('largest sum',maxs,'positive price vertices',active)
    print('minimum positive-price margin',best)
    print('total coefficient',sum(W)+2*B*sum(C))
    assert active
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions must be enabled.')
    verify()
