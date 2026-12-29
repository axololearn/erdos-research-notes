"""Exact small tests for the seven-slot profile estimate. Python >=3.10."""
from itertools import product
from random import Random

ROWS=range(1,8)
CAPS=[tuple(i-1 for i in ROWS if (i&j).bit_count()%2) for j in ROWS]
LINES=[tuple(i for i in range(7) if i not in cap) for cap in CAPS]

def allowed(b,n):
    return max(b)<=n and sum(b)<=4*n and all(sum(b[i] for i in line)<=2*n for line in LINES)

def fill(a,n):
    z=list(a)
    while sum(z)<4*n:
        for j in range(7):
            z[j]+=1
            if allowed(z,n):break
            z[j]-=1
        else:raise AssertionError('premature stop')
    w=[sum(z[i] for i in c)-2*n for c in CAPS]
    assert min(w)>=0 and sum(w)==2*n
    odd=[i for i,x in enumerate(w) if x%2]
    assert len(odd) in (0,4)
    assert not odd or tuple(odd) in CAPS
    for j,i in enumerate(odd):w[i]+=1 if j else -1
    u=[x//2 for x in w]
    assert min(u)>=0 and sum(u)<=n+1
    assert all(sum(u[j] for j,c in enumerate(CAPS) if i in c)>=a[i] for i in range(7))
    return len(odd)>0

def prices(n,h,d,a):
    # Inputs are multiples of 1/N written as integers. Prices use units 1/(2N).
    z=2*(n-h)
    d,a=2*d,2*a
    if d<=2*z:
        p=(z,z,max(z,a+d//2-z),max(z,a+d//2-z))
    elif 2*a>=d:
        p=(z,d-z,a,a)
    else:
        v=max(z,a-z)
        p=(z,d-z,v,d-v)
    assert z<=min(p)<=max(p)<=2*n
    assert p[0]+p[1]>=d and p[2]+p[3]>=d
    assert min(p[:2])+min(p[2:])>=a and sum(p)>=d+2*a
    q=tuple(t if t>z else 0 for t in p)
    assert 2*sum(q)<=3*(d+a)+2*max(0,5*h-4*n)
    if any(q):assert a+d>2*z
    return q

def balance(seq):
    load=[0]*4
    upper=0
    for n,h,d,a in seq:
        q=prices(n,h,d,a)
        upper=max(upper,2*n)
        q1,q2=sorted((q[:2],q[2:]),key=sum)
        if sum(load[:2])<sum(load[2:]):q1,q2=q2,q1
        for s,row in ((0,q1),(2,q2)):
            left,right=sorted(row)
            if load[s]<load[s+1]:left,right=right,left
            load[s]+=left
            load[s+1]+=right
        assert abs(sum(load[:2])-sum(load[2:]))<=2*upper
        assert max(abs(load[i]-load[i+1]) for i in (0,2))<=upper
        assert 4*max(load)<=sum(load)+4*upper

def checks():
    assert all(set(c)|set(e)!=set(range(7)) for c in CAPS for e in CAPS)
    total=rounded=0
    for n in range(1,5):
        for a in product(range(n+1),repeat=7):
            if allowed(a,n):
                rounded+=fill(a,n)
                total+=1
    print('integer profiles',total,'rounded',rounded)
    total=0
    for n in range(1,51):
        for h in range(n+1):
            for d in range(h+1):
                for a in range(min(h,n-(d+1)//2)+1):
                    prices(n,h,d,a)
                    total+=1
    print('local price cases',total)
    rng=Random(64404)
    for _ in range(1000):
        seq=[]
        for _ in range(40):
            n=rng.randint(1,100000)
            h=rng.randint(0,n)
            d=rng.randint(0,h)
            a=rng.randint(0,min(h,n-(d+1)//2))
            seq.append((n,h,d,a))
        balance(seq)
    print('balances',1000)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions must be enabled.')
    checks()
