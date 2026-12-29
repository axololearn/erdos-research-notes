"""Finite tests of the comparative-count identity and the renewed seed step.
No artificial set of maxima is asserted to come from a valid prefix.
"""
from collections import Counter,defaultdict
from itertools import combinations,product
from random import Random

def split(a,b):
    q=(a-b)&(b-a)
    return q,a%q

def edge(a,b):
    node=split(a,b)
    return node,(a//node[0])%2

def exposed(S):
    for a,b in combinations(sorted(S),2):
        heads=[2*a-b,3*a-2*b,2*b-a,3*b-2*a]
        if not heads[0]<0<=heads[2] or any(y in S for y in heads):continue
        assert heads[1]<heads[0]<0<=heads[2]<heads[3]
        assert len({a,b,*heads})==6
        yield a,b

def minority(S,exhaust=False):
    counts=defaultdict(Counter)
    targets=set()
    edges=[]
    for a,b in exposed(S):
        k,i=edge(a,b)
        assert edge(b,a)==(k,1-i)
        counts[k][i]+=1
        edges.append((k,i))
        for u,v in ((a,b),(b,a)):
            c,d=2*v-u,3*v-2*u
            assert (3*c-2*d,2*c-d)==(u,v)
            assert (c,d) not in targets
            targets.add((c,d))
            assert (d>c)==(c>=0)
            assert (edge(c,d) if c>=0 else edge(d,c))==(k,i)
    val=sum(min(row[0],row[1]) for row in counts.values())
    if exhaust:
        indexes={n:j for j,n in enumerate(counts)}
        observed=min(sum(p[indexes[k]]==i for k,i in edges)
                     for p in product((0,1),repeat=len(indexes)))
        assert val==observed
    return len(edges),val

def tree(mod,r,k,rng):
    if k==0:return [r]
    a,b=r,r+mod
    if rng.randrange(2):a,b=b,a
    return tree(2*mod,a,k-1,rng)+tree(2*mod,b,k-1,rng)

def renew(h,root,rng,t=1):
    leaves=tree(h,root,5,rng)
    mod=32*h
    L=mod*(50*t+2)
    Y=[0]*32
    limit=4*L
    for j in reversed(range(32)):
        Y[j]=limit+(leaves[j]-limit)%mod+mod*rng.randrange(3)
        limit=2*Y[j]-L
    J=Y[20]
    assert Y[17]>=8*J-7*L
    low=defaultdict(set)
    high=defaultdict(set)
    for r in leaves[:16]:
        for u in (16,20,22):
            y,z=Y[u:u+2]
            assert (y-z)%mod==mod//2
            seeds=[(2*y-r)%mod+mod*j for j in range(50*t)]
            first=set(rng.sample(seeds,9*t))
            second=set(rng.sample(seeds,9*t))
            for x in set(seeds)-first-second:
                assert 0<=x<=L
                for a in (y,z):
                    assert a-2*x>L+1
                    c,d=2*a-x,3*a-2*x
                    assert c%mod==r and d%mod in leaves[24:] and d>Y[24]
                    if u==16:
                        assert c>=8*J
                        high[c%(2*mod)].add(c)
                    else:
                        assert c<=2*J
                        low[c%(2*mod)].add(c)
    assert len(low)==len(high)==32 and low.keys()==high.keys()
    assert min(map(len,low.values()))>=64*t
    assert min(map(len,high.values()))>=32*t

def main():
    if not __debug__:raise SystemExit("Enable assertions.")
    rng=Random(195)
    nums=range(-5,5)
    for n in range(11):
        for a in combinations(nums,n):minority(set(a),True)
    print("1024 small supports checked against every relevant binary choice")
    for k in range(8):
        for _ in range(12):
            renew(1<<k,rng.randrange(1<<k),rng,1+rng.randrange(3))
    print("96 renewal tests using losses on both siblings")
    for n in (8,16,32,64,128,256):
        S=set(range(-n,n))
        a,b=minority(S)
        assert b>0
        print("radius",n,"exposed",a,"minority",b)
    for _ in range(100):
        S={s for s in range(-256,256) if rng.randrange(2)}
        minority(S)
    print("100 additional supports with holes checked")

if __name__=='__main__':main()
