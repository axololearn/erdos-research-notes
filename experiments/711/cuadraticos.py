"""Verificaciones finitas del segundo momento en notes/711/cuadraticos.md."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
from math import gcd

if not __debug__:
    raise RuntimeError("Se necesitan las aserciones")


@lru_cache(None)
def tau(n):
    return sum(n%d==0 for d in range(1,n+1))


def modular(Q):
    """Cuenta ternas vía convolución de pares sobre la gráfica de inversión."""
    xs={a:pow(a,-1,Q) for a in range(Q) if gcd(a,Q)==1}
    pairs=Counter(((x+y)%Q,(xs[x]+xs[y])%Q) for x,y in product(xs,repeat=2))
    energy=sum(m*m for m in pairs.values())
    assert energy<=2*Q**2*tau(Q)**2
    counts=Counter(x*y%Q for x,y in product(range(Q),repeat=2))
    assert all(v<=Q*tau(gcd(c,Q)) for c,v in counts.items())
    return energy


def layers(n,Q,u,v,w,K,D):
    assert n>=2*Q and gcd(u,Q)==1 and 1<=D<=(n+1)//2
    band=range(n-D+1,n+1)
    inds=range((K+1)//2,K)
    t={i:(v+i)*pow(u,-1,Q)%Q for i in inds}
    starts={q:(u*q*q+v*q+w)%Q for q in band}
    rows=defaultdict(list)
    for i,q in product(inds,band):
        rows[starts[q]+i*q].append((i,q))
    diag=Counter()
    mixed=Counter()
    lifted=Counter()
    for x,arr in rows.items():
        if 8*D*K<=n:
            assert len({i for i,q in arr})<=2
        for (i,r),(j,q) in combinations(arr,2):
            if i==j:
                h=q-r
                assert 0<h<D and h*i<Q
                assert h*(u*(2*q-h)+v+i)%Q==0
                diag[i,h]+=1
            else:
                assert i<j and abs(i*r-j*q)<Q
                A=2*r+t[i]-2*q-t[j]
                B=2*r+t[i]+2*q+t[j]
                c=t[i]**2-t[j]**2
                assert (A*B-c)%Q==0 and gcd(c,Q)==gcd((i-j)*(2*v+i+j),Q)
                mixed[i,j]+=1
                lifted[i,j,r%Q,q%Q]+=1
    for (i,h),count in diag.items():
        assert Q*count<=2*(Q+D*gcd(h,Q))
    for (i,j,r,q),count in lifted.items():
        assert Q*K*(count-1)<=2*D*gcd(i,j)
    numclasses=Counter((i,j) for i,j,r,q in lifted)
    for (i,j),count in numclasses.items():
        assert count<=16*Q*tau(gcd((i-j)*(2*v+i+j),Q))
    same=len(inds)*D+2*sum(diag.values())
    assert same<=len(inds)*5*D+8*D*tau(Q)
    assert sum(len(v)**2 for v in rows.values())==same+2*sum(mixed.values())
    for s in {i+j for i,j in mixed}:
        assert 2*sum(c for (i,j),c in mixed.items() if i+j==s)<=same
    return sum(diag.values()),sum(mixed.values())


if __name__=='__main__':
    print("suma de energías para Q de 1 a 120",sum(map(modular,range(1,121))))
    totals=Counter()
    for Q in range(1,61):
        for n,D in ((2*Q,Q),(24*Q,12*Q),(128*Q,2*Q)):
            for u in (1,-1,next(x for x in range(2,Q+3) if gcd(x,Q)==1)):
                for v,w in ((0,0),(-5,4),(-6,1),(Q//3,2)):
                    a,b=layers(n,Q,u,v,w,8,D)
                    totals.update(casos=1,misma=a,distintas=b)
    print(dict(totals))
