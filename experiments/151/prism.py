"""Case 53 with a four-clique. Python 3, pass the path to geng."""
from anchors import parse6,overlap,configurations,permutations
from functools import lru_cache
import subprocess
import sys

@lru_cache(None)
def scan(typ):
    R=set()
    for n in range(3,9):
        for line in subprocess.check_output([sys.argv[1],'-qd1',str(n)],text=True).splitlines():
            a=parse6(line)
            t=overlap(a)
            if t is None or max(b.bit_count() for b in a)>5:continue
            for (A,c,l,N),(P,g) in configurations(a,t,typ,8):
                if max(l)>3:continue
                simple=(typ==3 and A==0 and N==1)
                for p in permutations(range(3)):
                    if g is not None and P[p[0]]!=g:continue
                    R.add((simple,A,c,tuple(l[i] for i in p)))
    return R

def options(profile,i):
    deficient=(profile==1 and i==3)
    double=(profile==2 and i>=2)
    ids=[5-i,0,1] if double else [j for j in range(4) if j!=i]
    R={}
    for simple,A,c,ls in scan(4 if double else 3):
        if deficient and A>4:continue
        l=[0]*4
        for j,y in zip(ids,ls):l[j]=y
        key=(simple and not deficient,tuple(l),A)
        R[key]=min(R.get(key,100),c+A*int(deficient))
    return R

def bounds(profile):
    price=[([0,1,7,10] if profile==0 or profile==1 and j==3 else [0,6,9]) for j in range(4)]
    # State consists of four enlargement sizes, whether a centre exists,
    # and the total number of active singleton slots at this clique.
    DP={((0,)*4,False,0):0}
    for i in range(4):
        M={}
        for (s,l,A),c in options(profile,i).items():
            for (counts,has,tot),cost in DP.items():
                y=tuple(u+v for u,v in zip(counts,l))
                if any(u>=len(price[j]) for j,u in enumerate(y)):continue
                key=(y,has or s,tot+A)
                M[key]=min(M.get(key,1000),cost+c)
        DP=M
    P={}
    for (y,has,tot),cost in DP.items():
        paid=cost+sum(price[j][u] for j,u in enumerate(y))
        P[has,tot]=min(P.get((has,tot),1000),paid)
    return P

def main():
    assert __debug__
    for p,b in enumerate([46,36,38]):
        R=bounds(p)
        lower=min(c for (s,a),c in R.items() if not s)
        high=min(c for (s,a),c in R.items() if s and a+2*(p==2)>7)
        maximum=max(a for (s,a),c in R.items() if c<=b)
        print('profile',p,'budget',b,'no centre',lower,'too many active',high,'maximum active',maximum)
        assert min(lower,high)>b
        assert maximum+2*(p==2)<=7

if __name__=='__main__':
    main()
