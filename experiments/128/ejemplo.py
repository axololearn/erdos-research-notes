from itertools import islice
from sys import stdin

def independence(s):
    return 0 if not s else max(1+independence(s&~(s&-s)&~g[(s&-s).bit_length()-1]),independence(s&(s-1)))

def cut():
    c=[0]*(1<<(n-1))
    for s in range(1,len(c)):
        i=(s&-s).bit_length()-1
        c[s]=c[s&(s-1)]+g[i].bit_count()-2*(g[i]&s).bit_count()
    return max(c)

def three(A,B,C,R):
    if not R:return True
    i=(R&-R).bit_length()-1
    for a,b,c in ((A,B,C),(B,A,C),(C,A,B)):
        if not g[i]&a and three(a|(1<<i),b,c,R&(R-1)):return True
    return False

for j,line in enumerate(stdin):
    n,*g=map(int,line.split())
    if n!=18 or len(set(g))!=n:continue
    d=[x.bit_count() for x in g]
    m=sum(d)//2
    if max(d)>7 or m<52 or min(d)>6:continue
    if independence((1<<n)-1)!=6:continue
    if three(0,0,0,(1<<n)-1):continue
    C=cut()
    if 4*n*n*C>=25*m*m:continue
    assert all(not (g[i]>>i&1) for i in range(n))
    for i in range(n):
        for k in range(i):
            assert (g[i]>>k&1)==(g[k]>>i&1)==int(not (g[i]&g[k]))
    print(j,g,d,m,C)
    break
