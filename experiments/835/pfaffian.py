"""Independent signs on rows of the odd graph and random covers of complete graphs."""
from itertools import combinations
from math import comb
from random import Random


def binary(x):
    return x>0 and (x&(x-1))==0


def parity(order):
    assert set(order)==set(range(len(order)))
    seen=set()
    sign=len(order)%2
    for i in order:
        if i not in seen:
            sign^=1
            j=i
            while j not in seen:
                seen.add(j)
                j=order[j]
    return sign


def row_inversions(k):
    m=2*k-1
    hist=0
    R=0
    for Z in combinations(range(m),k-1):
        mask=((1<<m)-1)^sum(1<<z for z in Z)
        while mask:
            b=mask&-mask
            R^=(hist//(2*b)).bit_count()%2
            hist^=b
            mask^=b
    assert hist==0
    return R


def reference(k):
    """Sign of the pairing via oriented edges in the original row order."""
    m=2*k-1
    full=(1<<m)-1
    start={}
    number=0
    order=[]
    for Z in combinations(range(m),k-1):
        mask=sum(1<<z for z in Z)
        for j in range(m):
            if mask>>j&1:
                continue
            other=full^mask^(1<<j)
            if mask>>(j==0)&1:
                start[mask,j]=number
            else:
                order.extend((start.pop((other,j)),number))
            number+=1
    assert not start and len(order)==number
    return parity(order)


def formula(k):
    m=2*k-1
    r=k-1
    R=0
    for l in range(1,m):
        for d in range(min(l,r+1)):
            t=r-d
            R^=comb(l-1,d)*t*comb(comb(m-l,t)+1,2)%2
    return R


def trial(k,q,rng):
    """Random q-fold covers. The sign formula includes no local-star convention."""
    p=k+1
    order=[]
    s=0
    def index(a,x,d):
        return (q*a+x)*k+d-(d>a)
    for a,b in combinations(range(p),2):
        perm=rng.sample(range(q),q)
        s^=parity(perm)
        for x,y in enumerate(perm):
            order.extend((index(a,x,b),index(b,y,a)))
    assert parity(order)==(s^(q*comb(p,4)%2))


if __name__=='__main__':
    for k in range(4,13,2):
        R=formula(k)
        assert R==row_inversions(k)
        if k<=8:
            assert R==reference(k)
        print("direct order",k,R)
    for k in range(4,257,2):
        q=comb(2*k,k)//(2*(k+1))
        assert formula(k)==(binary(k-2)^(q*comb(k+1,4)%2))
    print("checked arithmetic for all even k from 4 to 256")
    rng=Random(835)
    count=0
    for k in range(4,25,2):
        for q in range(1,20):
            for _ in range(3):
                trial(k,q,rng)
                count+=1
    print("checked color order on random covers:",count)
