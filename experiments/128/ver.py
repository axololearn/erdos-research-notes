"""Check all reported upper bounds directly. Send one extremizer per order to capas."""
from itertools import zip_longest
from collections import Counter
from fractions import Fraction as F
import sys
graphs,answers=sys.argv[1:3]
M={}
for i,(gline,line) in enumerate(zip_longest(open(graphs),open(answers))):
    n,*g=map(int,gline.split())
    j,h,a,b,s,v=map(int,line.split())
    assert len(g)==h==n and i==j and s<1<<n and 0<=v<n and not s>>v&1 and b>0
    t=((1<<n)-1)^s
    left=sum((x&s).bit_count() for k,x in enumerate(g) if s>>k&1)
    right=sum((x&t).bit_count() for k,x in enumerate(g) if t>>k&1)
    d=g[v].bit_count()
    assert 0<=right-left<=2*d and d>0
    assert b*(left*d+(right-left)*(g[v]&s).bit_count())==2*d*a
    assert b*(right*d-(right-left)*(g[v]&t).bit_count())==2*d*a
    assert 50*a<=n*n*b
    if n not in M:M[n]=[0,-1,0,None]
    row=M[n]
    row[0]+=1
    if a>row[1]*b:row[1:]=[F(a,b),0,gline]
    if a==row[1]*b:row[2]+=1
for n,(count,c,k,g) in M.items():
    print(n,count,c,k,file=sys.stderr)
    print(g,end='')
