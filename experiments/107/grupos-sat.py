"""Encode the maximum size of a substitution of a fixed quotient, see grupos.md."""
from grupos import sources,prepare,polygons
from functools import cache

import sys

assert __debug__
target=int(sys.argv[3])
p=dict(sources(sys.argv[1]))[sys.argv[2]]
op,F=prepare(p)
pol=polygons(p)
V={}
E=[]
def var(*args):
    return V.setdefault(args,1+len(V))

@cache
def flag(key):
    if len(key)==1:return key[0]
    f=var("flag",key)
    for z in key:E.append([-z,f])
    return f

def demand(i,d):
    return var('d',i,d)
def sel(t):return var("select",*t)
need=target-len(p)
assert need>0
E.append([demand(len(p),need)])
for d in range(1,need+1):
    E.append([-demand(0,d)])
for i,g in enumerate(op):
    cap=g[0][0]-1 if g else 0
    for d in range(1,need+1):
        for k in range(min(d-1,cap)+1):
            E.append([-demand(i+1,d),demand(i,d-k)] + [sel(t) for m,t,c in g if m>=k+2])

def forbid(lists,need,sofar):
    if need==0:
        E.append(sofar)
        return
    if not lists or sum(map(len,lists))<need:return
    forbid(lists[1:],need,sofar)
    for d,f in enumerate(lists[0][:need],1):
        forbid(lists[1:],need-d,sofar+[-f])

for h,q in enumerate(pol):
    lists=[]
    for i in q:
        L=[]
        for d in range(6-len(q)):
            group=tuple(sel(t) for m,t,c in op[i] if d<len(c) and (c[d]>>h)&1)
            if not group:break
            L.append(flag(group))
        if L:lists.append(L)
    forbid(lists,7-len(q),[])
print("p cnf",len(V),len(E))
for row in E:print(*row,0)
if len(sys.argv)>4:
    vals={int(j) for line in open(sys.argv[4]) if line.startswith("v ") for j in line.split()[1:]}
    for g in op:
        hits=[(m,t) for m,t,c in g if sel(t) in vals]
        if hits:print(*max(hits)[1],file=sys.stderr)
