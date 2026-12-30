"""Local tests for integer tail windows. Only finite diagnostics.

For each hit, recover all possible previous denominators modulo each
prime of the active numerator by solving quadratic preimage equations.
The true denominator is kept separately and is not used for filtering.
"""
from math import gcd, isqrt


def factors(n):
    p = 2
    while p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1


def preimages(history, jumps, p):
    roots = {jumps[-1] % p}
    acc = 0
    for d, h in enumerate(reversed(jumps[:-1]), 1):
        a = acc
        acc += h
        if acc % p == 0:
            break
        targets = {(acc * x) % p for x in roots}
        roots = {y for y in range(p) if y*(y+a) % p in targets}
        assert (-history[-1-d][1]) % p in roots
        yield len(roots)


def paths(bound=180, q=3, steps=10):
    cts = {}
    sec = 0
    for v in range(2, bound+1):
        for u in range(q+1,v):
            if gcd(u,v)>1:
                continue
            c,d = u,v
            hist, jumps = [], []
            for _ in range(steps):
                a,r=divmod(d,c)
                if 2*r>c:
                    a+=1
                    r-=c
                a+=1
                if not r or q*abs(r)>=c:
                    break
                h=-r
                hist.append((c,d))
                jumps.append(h)
                assert a*c==d+c+h
                for p in factors(c):
                    for j,w in enumerate(preimages(hist,jumps,p),1):
                        k,b=cts.get(j,(0,0))
                        cts[j]=k+1,b+w
                        if j==2 and jumps[-2]==h:
                            prev=jumps[-3]
                            y=-hist[-3][1]
                            assert any(((2*y+h)**2-z)%p==0 for z in
                                       (h*(5*h+4*prev),-h*(3*h+4*prev)))
                            sec+=1
                c,d=c+h,a*d
    print('depth witnesses surviving_roots')
    for j,v in sorted(cts.items()):
        print(j,*v)
    print('second tests',sec)


if __name__ == '__main__':
    paths()
