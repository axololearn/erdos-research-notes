"""Check finite instances of the residue lifting and depth calculation."""
from fractions import Fraction
from random import Random
from mass import tree

def schedule(d):
    j,n=4,10
    while j+n<d:
        u=min(d-j-1,2*n-8)
        s=u-n+2
        assert 2<=s<=n-6
        assert 4*s+2**s-1<=2**(n-5)-1
        n=u
        j+=1
    assert n+j==d
    assert 2**j<=1024*d
    assert (2**n-1)*d*4096>2**d
    return j,n

def covers(odds,k):
    mask=1
    allbit=(1<<k)-1
    for w in odds:
        a=w%k
        assert a%2
        mask|=((mask<<a)|(mask>>(k-a)))&allbit
    return mask==allbit

def test_layer(n,j,rng):
    N,h=1<<n,1<<j
    mod=h*N
    root=rng.randrange(h)
    leaves=tree(h,root,n,rng)
    L=mod
    y=[0]*N
    low=4*L
    for i in reversed(range(N)):
        y[i]=low+(leaves[i]-low)%mod
        low=2*y[i]-L
    z=y[N//2]
    ordered=[]
    translations=[]
    for i in reversed(range(N//2+8,3*N//4,8)):
        v,w=y[i+3],y[i]
        ordered.extend((v,w))
        assert (w-v)%(mod//2)==mod//4
        a=2*(w-v)
        assert a%(mod//2)==0 and (a//(mod//2))%2==1
        translations.append(a//(mod//2))
    ordered.append(z)
    assert all(6*v<=w for v,w in zip(ordered,ordered[1:]))
    small=leaves[0]
    for y0 in ordered:
        assert y0-2*small>L+1
        a,b=2*y0-small,3*y0-2*small
        assert leaves.index(b%mod)>=3*N//4
        assert 0<=a<=2*y0
        small=a
    for s in range(2,n-5):
        k=1<<s
        p=2*s
        assert len(translations)>=2*p+k-1
        assert covers(translations[2*p:2*p+k-1],k)
        u=50
        for i in range(p):u=2*u-36
        assert u==36+14*k*k and u//(k//2)-18*(k-1)>50

def finite_upper(d,rng):
    H=1<<d
    leaves=tree(1,0,d,rng)
    M=7
    p=[M*4**(H-i-1) for i in range(H)]
    n=[M*4**i for i in range(H)]
    rank={r:i for i,r in enumerate(leaves)}
    for i,a in enumerate(leaves):
        for j in range(i+1,H):
            b=leaves[j]
            u=rank[(2*b-a)%H]
            v=rank[(2*a-b)%H]
            assert 2*p[j]<=p[u] and 2*n[i]<=n[v]
            assert 2*p[j]+n[i]+1<=p[u] or 2*n[i]+p[j]+1<=n[v]

if __name__=='__main__':
    if not __debug__: raise SystemExit('Assertions must be enabled.')
    rng=Random(49195)
    for d in range(14,5001):schedule(d)
    print('depth schedules',5000-14+1)
    for n in (10,11,12):
        for j in (1,4,19):
            test_layer(n,j,rng)
    print('residue layers',9)
    def g(n):return 1-Fraction(2,3)**(n-9)
    assert g(9)==0 and g(10)==Fraction(1,3)
    assert g(10)/32==Fraction(1,96)
    for n in range(10,501):
        assert 2*g(n)<=g(n-1)+g(2*n-8)
        assert 4*(n-6)+2**(n-6)-1<=2**(n-5)-1
    q=Fraction(89,144)
    C=Fraction(511,512)
    assert q**2+1/q==Fraction(3690953,1845504)<2
    assert 42*C*(1-q)/16==Fraction(196735,196608)>1
    assert (1-C)*1024==2
    print('both-child induction checks',491)
    for d in range(1,10):
        for _ in range(3):finite_upper(d,rng)
    print('finite-depth constructions',27)
