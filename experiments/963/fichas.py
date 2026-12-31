import sys
from math import gcd
from itertools import combinations,product
from fractions import Fraction as F
if not __debug__:sys.exit("assertions required")
def norm(A):
 best=None
 for a,b,c in product(A,repeat=3):
  p,q=b[0]-a[0],b[1]-a[1]
  r,s=c[0]-a[0],c[1]-a[1]
  det=p*s-q*r
  if det==0:continue
  z=sorted(((x*s-y*r),(y*p-x*q))for x,y in A)
  m,n=map(min,zip(*z))
  U=tuple((x-m,y-n)for x,y in z)
  g=gcd(*(k for w in U for k in w))
  U=tuple((x//g,y//g)for x,y in U)
  x,y=map(max,zip(*U));v=(x*y,x,y,U)
  if best==None or v<best:best=v
 return best[-1]
def aff(F,n=3):
 a=list(map(sum,combinations(F,n)))
 return len(set(a))==len(a)
def test(A):
    n=len(A)
    G=[f for f in combinations(A,5)if aff(f,2)]
    assert G
    if n>=12:
        cap=25-n
        P3=[{sum(f)-2*i for i in f}|set(map(sum,combinations(f,3))) for f in G]
        Q=[s for s in P3 if len(s)<=cap]
        assert any(not a&b for a in Q for b in Q),A
    if n==11:
        def distances(f):
            P=set(map(sum,combinations(f,2)))
            return {x-y for x in P for y in P if x>y}
        D=set.intersection(*(distances(f)for f in G))
        assert len(D)<=10,(A,D)
    pairs=[(set(map(sum,combinations(f,2)))|{sum(f)-2*i-j for i,j in product(f,f)if i!=j},
            {sum(f)-i for i in f})for f in G]
    C=set.intersection(*(x for x,y in pairs))
    assert not set.intersection(*(y for x,y in pairs))
    W,Z=Counter(),Counter()
    for d in set.union(*(x for x,y in pairs))-C:
        for s in set.intersection(*(y for x,y in pairs if d not in x)):
            W[s-d]+=1
            Z[s+d]+=1
    if n>=12:
        assert len(C)+max([0,*Z.values()])<5,(A,C,Z)
    else:
        assert len(C)+max([0,*W.values()])<=10,(A,C,W)
        if len(C)<3:
            assert sum(len(C)+v>=8 for v in Z.values())<=6,(A,C,Z)
        else:
            assert len(C)+max([0,*Z.values()])<=8,(A,C,Z)

from collections import Counter
n=int(sys.argv[1])
assert n in (11,12)
shapes=set()
raw=set()
fixed={tuple(range(13))}
for line in sys.stdin:
    rays=tuple(tuple(map(int,s.split())) for s in line.split(':')[0].split('/')[1:])
    A=tuple(sorted(zip(*rays)))
    if len(set(A))<n:continue
    assert len(rays) in (1,2) and all(len(v)==n for v in rays)
    raw.add(A)
for A in raw:
    if len(A[0])==2:shapes.add(norm(A))
    else:
        z=tuple(t[0] for t in A)
        z=tuple(t//gcd(*z) for t in z)
        fixed.add(min(z,tuple(z[-1]-x for x in z[::-1])))
assert len(shapes)==(9 if n==11 else 2)
print(n,len(fixed),len(shapes),flush=True)
for shape in shapes:
    X,Y=map(max,zip(*shape))
    assert {(1,0),(0,1)}<={(a-c,b-d) for (a,b),(c,d) in product(shape,repeat=2)}
    for u in range(-8*Y,8*Y+1):
        for v in range(1,8*X+1):
            if gcd(u,v)!=1:continue
            A=tuple(sorted(i*u+j*v for i,j in shape))
            if len(set(A))==n:fixed.add(A)
    test(tuple(sorted(i*(8*Y+1)+j for i,j in shape)))
for A in sorted(fixed):test(A)
print(n,len(fixed),'checked',flush=True)
