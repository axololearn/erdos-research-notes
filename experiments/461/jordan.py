"""Check the divisor weights for 461 in exact arithmetic and sample real powers."""
from math import exp, log


def sample(n, t, s, exact=False):
    small = list(range(t+1))
    for p in range(2,t+1):
        if small[p] == p:
            for d in range(2*p,t+1,p):
                small[d] = min(small[d],p)
    j = [0,1]
    x = [1]*t
    w = [0]*t
    total = 0
    for p in range(2,t):
        if small[p] != p:
            continue
        for i in range((-n-1)%p,t,p):
            rem = n+i+1
            while rem%p==0:
                rem //= p
                x[i] *= p
    for d in range(2,t+1):
        p = small[d]
        v = p**s if exact else exp(s*log(p))
        j.append(j[d//p]*(v if (d//p)%p==0 else v-1))
    ref = sum(v**s for v in range(1,t+1))
    if exact:
        assert sum(j[d]*(t//d) for d in range(1,t+1)) == ref
    for d in range(1,t+1):
        if d>1 and small[d]==t:
            continue
        total += j[d]*((n+t)//d-n//d)
        for i in range((-n-1)%d,t,d):
            w[i] += j[d]
    if exact:
        assert sum(w) == total
        assert all(u==v**s for u,v in zip(w,x) if v<=t)
    else:
        assert abs(sum(w)-total)<1e-9*total
        assert all(abs(u-v**s)<1e-9 for u,v in zip(w,x) if v<=t)
    bound = sum(j[1:])
    assert abs(total-ref) <= bound+1e-9*ref
    ordinary = sum(u for u,v in zip(w,x) if v<=t)
    scale = t**(1+s)
    return [n,t,len(set(x)),sum(v>t for v in x),s,ordinary/scale,(total-ordinary)/scale,
            max(w)/t**s,bound/scale]


def main():
    print("n T f exceptional s ordinary exceptional_mass peak_weight rounding_bound")
    for n,t in ((360352,15),(2162151,17),(12252230,18),(73513430,19),
                (0,10000),(10**40+33,10000),(10**80+135,64000)):
        for k in (1,2,3):
            sample(n,t,k,True)
        for s in (1/log(t),1/(log(log(t))**2),1.0):
            r = sample(n,t,s)
            print(*r[:4],*(f"{v:.6f}" for v in r[4:]))


if __name__=="__main__":
    main()
