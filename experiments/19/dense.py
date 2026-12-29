"""Finite certificate for components with a vertex of degree six or more."""
from collections import Counter
from functools import cache
from itertools import combinations, permutations
import json
from pathlib import Path
from subprocess import check_output
import sys

@cache
def signs(d):
    return [(p,(-1)**sum(i>j for i,j in combinations(p,2))) for p in permutations(range(d))]

def coefficient(h,edges,t):
    n=len(h)
    inc=[[i for i,e in enumerate(edges) if v in e] for v in range(n)]
    order=sorted(range(n),key=lambda i:len(h[i]))
    incident=[0]*len(edges)
    def visit(k):
        L=inc[order[k]]
        if k==n-1:
            p=[t[e] for e in L]
            if sorted(p)!=list(range(len(p))):return 0
            return (-1)**sum(i>j for i,j in combinations(p,2))
        total=0
        for p,sgn in signs(len(L)):
            if any(t[e]<x or (incident[e] and t[e]!=x) for x,e in zip(p,L)):continue
            for e,x in zip(L,p):
                t[e]-=x
                incident[e]+=1
            total+=sgn*visit(k+1)
            for e,x in zip(L,p):
                t[e]+=x
                incident[e]-=1
        return total
    return visit(0)

def decode(s):
    n=ord(s[0])-63
    h=[set() for _ in range(n)]
    z=0
    for j in range(n):
        for i in range(j):
            if (ord(s[1+z//6])-63)&(32>>(z%6)):
                h[i].add(j);h[j].add(i)
            z+=1
    return h

def check(geng):
    cert=json.loads(Path(__file__).with_name('dense.json').read_text())
    counts=Counter()
    for n in range(7,16):
        entries=check_output([geng,'-cqD10d2',str(n),'9:15'],text=True)
        for s in entries.splitlines():
            h=decode(s)
            d=list(map(len,h))
            m=sum(d)//2
            if any(x%2 for x in d) or max(d)<6 or m in (13,14):continue
            if sum(x>2 for x in d)==1 and max(d)>=8:
                counts[m,'star']+=1
                continue
            E=[(i,j) for i,j in combinations(range(n),2) if j in h[i]]
            t,c=cert.pop(s)
            if len(t)!=m or not c or min(t)<0 or coefficient(h,E,t)!=c:raise ValueError(s)
            extra=[(i,j) if d[i]>d[j] else (j,i) for (i,j),z in zip(E,t)
                   for _ in range(z-(d[i]+d[j])//2)]
            if any(d[i] not in (6,8) or d[j]!=2 for i,j in extra):raise ValueError(s)
            limit=1 if m==9 else (2 if m<=12 else 3)
            if len(extra)>limit:
                if limit!=3 or len(extra)!=4:raise ValueError(s)
                a,b,e,f=extra
                if a!=b or a[0]!=e[0] or a[1]==e[1] or a[1] in h[e[1]]:raise ValueError(s)
            counts[m,str(len(extra))]+=1
    if cert:raise ValueError('unused certificates')
    for key,v in sorted(counts.items()):print(*key,v)
if __name__=='__main__':check(sys.argv[1])
