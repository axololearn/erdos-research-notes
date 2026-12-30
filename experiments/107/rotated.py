"""Count convex heptagons in integer coordinates of a triangular lattice."""
from itertools import combinations
from pathlib import Path
import sys,math

def points(k):
    r=[]
    for a,b in zip(k[::2],k[1::2],strict=True):
        r.extend([(a,b),(-b,a-b),(b-a,-a)])
    return r

def witnesses(p):
    from chains import table
    signs=table(p)
    n=len(p)
    safe={}
    for a in combinations(range(n),3):
        safe[a]=0
    for s in combinations(range(n),4):
        if sum(signs[t] for t in combinations(s,3))%2==0:
            for j,k in enumerate(s):safe[s[:j]+s[j+1:]]|=1<<k
    def extend(a,m):
        if len(a)==7:
            yield a
            return
        while m.bit_count()>=7-len(a):
            k=(m&(-m)).bit_length()-1
            m^=1<<k
            q=m
            for i,j in combinations(a,2):
                q &=safe[i,j,k]
            yield from extend(a+(k,),q)
    return list(extend((),(1<<n)-1))

if __name__=='__main__':
    row=min((list(map(int,r.split())) for file in sys.argv[1:] for r in Path(file).read_text().splitlines()),key=lambda x:x[2])
    p=points(row[3:])
    h=witnesses(p)
    assert len(h)==row[2]
    print(row[:3])
    print('Heptagons with least label divisible by three')
    for s in h:
        if s[0]%3==0:print(s)
    for j,(a,b) in enumerate(p[::3]):
        print(j, sum(all(x//3!=j for x in t) for t in h),round(math.sqrt(a*a+b*b-a*b),1),round(math.degrees(math.atan2(b*3**.5,2*a-b))%120,4))
