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
def P(g):
 x={a-b for a,b in combinations(g,2)}
 pairs=[(a+b,{a,b}) for a,b in combinations(g,2)]
 d={abs(a-b) for a,A in pairs for b,B in pairs if a!=b}|{abs(x)for x in x}
 s={a for a,A in pairs}|{sum(g)-2*a-b for a,b in product(g,g) if a!=b}
 return d,s
def calc(A):
 G=[f for f in combinations(A,5) if aff(f,2)]
 U=[P(g)for g in G]
 D=set.intersection(*(x for x,y in U));S=set.intersection(*(y for x,y in U))
 T={}
 for d in set.union(*(a for a,b in U))-D:
  for s in set.intersection(*(b for a,b in U if d not in a))-S:T.setdefault(s-d,set()).add(d)
 return D,S,T
def containing(A,B):
 for i in range(2,6):
  for x in combinations(A,i):
   if not aff(x,i//2):continue
   for y in combinations(B,7-i):
    if aff(x+y):return True
 return False
def test(A):
 A=tuple(sorted(A))
 D,S,T=calc(A)
 count=0
 k=23-len(A)
 if len(D)+len(S)>=k-1:
  assert k==11 and D==set(range(1,9))|{10} and len(S)==1 and next(iter(S))%2
 def valid(x,y,z):
  return y-x in D or y+x+z in S or y-x in T.get(z+2*x,set())
 for z in set(T)|{z-2 for z in T}:
  H=T.get(z,set())
  if z%2!=1 or len(D)+len(S)+len(H)<k-1:continue
  B=sorted(d for d in (H|D|{s-z for s in S}) if d>0)
  for b in combinations(B,k-1):
   if any(not valid(x,y,z)for x,y in combinations(b,2)): continue
   v=(z,)+tuple(z+2*x for x in b)
   count+=1
   if not containing(tuple(2*x for x in A),v):
    raise ValueError((A,v))
 return count
raw=set()
for line in sys.stdin:
 rays=tuple(tuple(map(int,s.split())) for s in line.split(':')[0].split('/')[1:])
 assert len(rays) in (1,2) and all(len(v)==12 for v in rays)
 A=tuple(sorted(zip(*rays)))
 if len(set(A))==12:raw.add(A)
fixed={tuple(range(13))}
shapes=set()
for A in raw:
 if len(A[0])==2:shapes.add(norm(A))
 else:
  z=tuple(x[0] for x in A)
  z=tuple(t//gcd(*z) for t in z)
  fixed.add(min(z,tuple(z[-1]-x for x in z[::-1])))
print("fixed and variable",len(fixed),len(shapes),flush=True)
assert len(fixed)>1 and shapes
tests=0
for shape in shapes:
 x,y=map(max,zip(*shape))
 assert {(x-i,j) for i,j in shape}==set(shape)=={(i,y-j) for i,j in shape}
 assert {(1,0),(0,1)}<={(a-c,b-d) for (a,b),(c,d) in product(shape,repeat=2)}
 for u in range(1,8*y+1):
  for v in range(1,8*x+1):
   if gcd(u,v)>1:continue
   A=tuple(sorted(i*u+j*v for i,j in shape))
   if len(set(A))==12:fixed.add(A)
 lines=sorted({F(u,v) for u in range(1,2*y+1) for v in range(1,2*x+1)}|{F(0)})
 for lo,hi in zip(lines,lines[1:]+[None]):
  l,r=lo.as_integer_ratio()
  h,s=hi.as_integer_ratio() if hi else (1,0)
  for i,j in [(0,1),(1,0),(1,1)]:
   u=100000*(l+h)+i;v=100000*(r+s)+j
   assert lo<F(u,v) and (hi is None or F(u,v)<hi)
   assert u//gcd(u,v)>8*y or v//gcd(u,v)>8*x
   A=tuple(sorted(u*v0+v*w for v0,w in shape))
   D,S,T=calc(A)
   b=len(D)+len(S)+max([0]+[len(e)for z,e in T.items() if z%2])
   assert b<10
   tests+=1
print("special and generic",len(fixed),tests,flush=True)
print("cliques",sum(test(A) for A in sorted(fixed)))
assert not any(aff(X)for X in combinations(range(22),7))
print("sharp")
