from itertools import combinations as C
from collections import Counter
def sets(g,k):
 def build(P,U):
  if len(P)==k:
   yield P
   return
  while U:
   i=(U&-U).bit_length()-1
   U &= U-1
   yield from build((*P,i),U&~g[i])
 return build((),(1<<len(g))-1)
def obstruct(g,k):
 f=list(sets(g,k))
 if not f: return False
 n=len(g)
 idx={t:1<<i for i,t in enumerate(C(range(n),k-1))}
 H={}
 def insert(S):
  y=sum(idx[t] for t in C(S,k-1))
  while y:
   p=y.bit_length()
   if p not in H:break
   y ^= H[p]
  return y
 for Z in sorted(set(S for x in range(n) for S in C([i for i in range(n) if i!=x and not g[x]>>i&1],k))):
  a=insert(Z)
  if a:H[a.bit_length()]=a
 return any(not insert(S) for S in f)
def clebsch(g):
 V=[x for x in range(32) if x.bit_count()%2==0]
 def go(a):
  if len(a)==len(g):return a
  i=max((j for j in range(len(g)) if j not in a),key=lambda j:sum(g[j]>>y&1 for y in a))
  for x in V:
   if x in a.values(): continue
   if all(((x^a[z]).bit_count()==4)==bool(g[z]>>i&1) for z in a):
    a[i]=x
    y=go(a)
    if y is not None:return y
    del a[i]
 return go({0:0})
import sys
k=int(sys.argv[1]); nmax=int(sys.argv[2]); tot=Counter(); fail=Counter(); rest=Counter()
for row in sys.stdin:
 n,*g=map(int,row.split())
 if n>nmax:break
 if max(x.bit_count() for x in g)>k:continue
 if next(sets(g,k+1),None) is not None:continue
 tot[n]+=1
 if obstruct(g,k):fail[n]+=1
 elif not clebsch(g):
  rest[n]+=1
  print(n,*g,flush=True)
print(tot,fail,rest,file=sys.stderr)
