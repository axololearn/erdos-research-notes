from itertools import product,combinations
from collections import Counter
from math import prod
import sys
R=[]
for m in [8,16,32,64]:
  for i in range(m//4):R.append((m,i))
N=len(R)*66+100
def idx(m,i,h):return 1+66*R.index((m,i%(m//4)))+h
C=set()
def add(*a):
 k=tuple(sorted(set(a)))
 if not set(k)&set(-t for t in k):C.add(k)
for m,i in R:
 add(idx(m,i,0));add(-idx(m,i,45))
 for j in range(1,45):
  add(-idx(m,i,j),idx(m,i,j-1))
 if m<64:
  for j in range(45):
   for k in range(45):
    if j+k<=45:add(idx(m,i,j+k),-idx(m*2,i,j),-idx(m*2,i+m//4,k))
    if j+k<=44:add(-idx(m,i,j+k+1),idx(m*2,i,j+1),idx(m*2,i+m//4,k+1))
  for j in range(1,45):add(idx(m,i,j),-idx(m*2,i,j));add(idx(m,i,j),-idx(m*2,i+m//4,j))
 if m==32:
  for j in range(1,45):add(idx(m,0,j),-idx(m,i,j))
 if m==16:
  add(-idx(m,i,23),-idx(m,i+2,2))
  add(-idx(m,i,27),-idx(m,i+2,1))
for j in range(21,45):add(idx(8,0,j+1),idx(8,1,65-j))
def check(poly,t,c):
 p=poly
 for _ in range(c):
  p2=Counter()
  for z,q in p.items():
   if not q:continue
   for j,u in enumerate(t):
    if u:
     y=list(z);y[j]+=1;p2[tuple(y)]+=q*u
  p=p2
 return p
def rules(m,k,lim):
 n=m//4
 a=[pow(3,j,m) for j in range(n)]
 r=8-k
 H=Counter(map(sum,product((-1,0,1),repeat=k)))
 signs=[t for t in product((-1,0,1),repeat=r) if t>(0,)*r and sum(map(abs,t))>=2]
 look=[(z if z<=m//2 else m-z) for z in range(m)]
 rates={1:1,2:2,3:3,4:5,5:8,6:14,7:23}
 base={6:[(14,H[3]),(18,10),(19,6),(20,5),(21,1),(22,0)],5:[(8,9),(9,5),(10,1),(11,0)]}.get(k,[(rates[k],H[3])])
 for S in combinations(range(1,n),r):
  factors=[]
  z=0
  for t in signs:
   j=look[sum(w*a[i] for w,i in zip(t,S))%m]
   if H[j]:
    factors.append((t,H[j])); z+=H[j]
    if z>lim:break
  if z>lim:continue
  p={(0,)*r:1}
  for t,c in factors:p=check(p,t,c)
  for d,f in p.items():
   if not f:continue
   # Only reduce one unary by intersection!
   use=base[:1] if 1 not in S else base
   if 3 in S and k==6:use=use+[(15,1),(16,0)]
   for h,mm in use:
    if h in (15,16) and d[S.index(3)]>0:continue
    if h not in (15,16) and 1 in S and d[S.index(1)]>0 and mm<H[3]:continue
    req=[h]+[d[j]+1+(mm if i==1 and h not in (15,16) else (mm if i==3 and k==6 and h in (15,16) else H[look[a[i]]])) for j,i in enumerate(S)]
    if max(req)>44:continue
    for i in range(n):add(*[-idx(m,i+j,e)for j,e in zip((0,)+S,req)])
for m,k,l in [(16,7,1),(32,7,1),(32,6,24),(32,5,24),(64,7,1),(64,6,20),(64,5,8),(64,4,6),(128,5,0),(128,4,0)]:
 if m>64:continue
 rules(m,k,l);print(m,k,len(C),file=sys.stderr)
for m in [16,32,64]:
 for i in range(m//4):
  for j in range(1,45):
   if j>22:
    # max total other classes
    add(-idx(m,i,j), -idx(m,i+m//8,2))
    if j>26:add(-idx(m,i,j), -idx(m,i+m//8,1))
   if m>=32:
    if j>=30:
     add(-idx(m,i,j))

for i in range(8):
 add(-idx(32,i,11),-idx(32,i+1,1),-idx(32,i+4,2),-idx(32,i+6,1))
 add(-idx(32,i,21),-idx(32,i+1,21),-idx(32,i+6,8))
 add(-idx(32,i,22),-idx(32,i+1,20),-idx(32,i+6,8))

for i in range(8):
 for x,h in [(13,12),(12,13)]:
  for j in range(1,15):
   for y in (1,):
    add(-idx(32,i,x),-idx(32,i+1,y),-idx(32,i+2,j),-idx(32,i+4,max(2,h+4-j)))
    if j>=6:
     add(-idx(32,i,x),-idx(32,i+1,y),-idx(32,i+6,j),-idx(32,i+5,max(2,h+7-j)))
print('p cnf',N,len(C))
for clause in sorted(C):print(*clause,0)
