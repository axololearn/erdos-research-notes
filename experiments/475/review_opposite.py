"""Independent test of the two constructions in the antipodal case of #475."""
from itertools import combinations, accumulate
from math import isqrt
from collections import Counter

def signed(x,p):
    return (x + p//2) % p - p//2

def alt(nums):
    return [y if not r%2 else -y for r,y in enumerate(nums)]

def combine(p,X,Y,d):
    return [a%p for a in X+[d]+[-y for y in Y[::-1]]+[-d]]

def cycle(p,U):
    d,*small=sorted({abs(signed(x,p)) for x in U},reverse=True)
    return combine(p,alt(small),alt(small),d)

def solve(p,B):
    """The missing pair was scaled to ±1, and B is the other 4-set."""
    U=set(range(2,p-1))
    rest=U-B
    if not rest:
        return 'empty', []
    if p==11:
        from itertools import permutations
        path=next(a for a in permutations(rest) if check(p,rest,a))
        return 'eleven',path
    if all(p-x in B for x in B):
        return 'symmetric',cycle(p,rest)
    a,b,c,d=sorted(B)
    for z in (b,c,d):
        s=(a+z)%p
        if s in B|{1,p-1} or p-s in B|{1,p-1}:
            continue
        assert s
        scaled={x*pow(s,-1,p)%p for x in U-{s,p-s}}
        base=[x*s%p for x in cycle(p,scaled)]
        for sign in (1,-1):
            steps=[sign*x%p for x in base]
            r=len(steps)
            starts={i for i,x in enumerate(steps) if x in B
                and steps[(i+1)%r] in B and (x+steps[(i+1)%r])%p in {s,p-s}}
            if len(starts)!=2:
                continue
            path=[]
            for i,x in enumerate(steps):
                if i in starts:
                    path.append((x+steps[(i+1)%r])%p)
                elif (i-1)%r not in starts:
                    path.append(x)
            return 'fusion',path
        raise AssertionError((p,B,s,base))
    x=next(x for x in B if {v*x%p for v in [1,-2,4,-3]}==B and 5*x%p in (1,p-1))
    m=p//2
    stem=alt(range(m-1,5,-1))
    u,v=([-1,-4],[-2,-3]) if len(stem)%2 else ([2,3],[1,4])
    return 'exception',[z*x%p for z in combine(p,stem+u,stem+v,m)]

def check(p,rest,path):
    return len(path)==len(rest)==len({s%p for s in accumulate(path)}) and set(path)==rest

def main():
    counts=Counter()
    for p in range(7,80,2):
        if any(p%f==0 for f in range(2,isqrt(p)+1)):
            continue
        U=set(range(2,p-1))
        for a,b,c in combinations(range(2,p-1),3):
            d=(-a-b-c)%p
            if not c<d<p-1: continue
            B={a,b,c,d}
            key,path=solve(p,B)
            assert check(p,U-B,path),(p,B,key,path)
            counts[key]+=1
    print('primes 7..79, omitted pair normalized to ±1')
    print('tests',sum(counts.values()),sorted(counts.items()))

if __name__=='__main__':
    main()
