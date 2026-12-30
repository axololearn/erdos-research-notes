"""Whole classes of denominators. Finite reachability only.

An input c,t,m denotes every d=t+km. Stop if the centered update
is not common to this class, if the step is zero or too big, or
when the requested finite horizon has been reached.
"""
from math import gcd


def step(c,t,m,q):
    if m%c:
        return
    h=(-t)%c
    if 2*h>c:
        h-=c
    if h==0 or q*abs(h)>=c:
        return
    u=c+h
    a=(u+t)//c
    scale=gcd(2*m,m+2*t+u)
    z=m//c*scale
    r=(t*a)%z
    # Check the exact gcd of all image differences via first differences.
    def val(k):
        d=t+m*k
        assert (d+u)%c==0
        return d*((d+u)//c)
    assert z==gcd(val(1)-val(0),val(2)-val(0))
    assert val(3)%z==r and val(-1)%z==r
    return u,r,z


def path(c,t,m,q,steps=24):
    visits=[(c,t,m)]
    for _ in range(steps):
        nxt=step(c,t,m,q)
        if nxt is None:
            break
        visits.append(nxt)
        c,t,m=nxt
    return visits


def scan(bound,q):
    """Maximize paths of >=2 steps with coprime first centers."""
    best=[]
    count=0
    for c in range(q+1,bound+1):
        for h in range(-((c-1)//q), (c-1)//q+1):
            if gcd(c,h)!=1:
                continue
            u=c+h
            # Needed for two nonzero steps: u divides m', which divides
            # 2*m*m/c. No assumption that t is coprime to u.
            for m in range(c,bound+1,c):
                if 2*m*(m//c)%u:
                    continue
                for t in range((-h)%c,m,c):
                    count+=1
                    v=path(c,t,m,q)
                    if len(v)>len(best):
                        best=v
    print(bound,q,count,len(best)-1,best)
if __name__=="__main__":
    for q in (3,5,9):
        scan(1000,q)
