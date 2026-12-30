"""Two searches for sigma(n) = 2n+2, n odd squarefree. Python >=3.8.
Run python3 -B experiments/470/exceso.py. See notes/470/exceso.md.
"""
from collections import Counter
from math import gcd, prod
from ocho import odd_primes

P = list(odd_primes(700000))
N = 10**75
stats = Counter()


def residue(m,a):
    # m is an odd nonempty prefix with a=sigma(m) and gcd(a,m)=1.
    return -pow(m,-1,a//2) % (a//2)


def rank(m,a,start,t):
    stats["rank"] += 1
    if a >= 2*m:
        assert a != 2*m+2
        return
    assert t >= 2
    if t == 2:
        D = 2*m-a
        x = residue(m,a)
        U = (4*m-1)//D
        J = D-a%D
        assert x > U and x*J > U*a*(U+1)
        stats["last two"] += 1
        return
    j, pool = start, []
    while True:
        while len(pool) < t:
            assert j < len(P)
            if gcd(P[j]+1,m) == 1:
                pool.append((j,P[j]))
            j += 1
        if a*prod(q+1 for i,q in pool) <= 2*m*prod(q for i,q in pool):
            return
        i,p = pool.pop(0)
        if (2*m-a)*p >= a-2:
            rank(m*p,a*(p+1),i+1,t-1)


def size(m,a,start):
    stats["size"] += 1
    if a >= 2*m:
        assert a != 2*m+2
        return
    if m*m > N and m*residue(m,a) > N:
        stats["size congruence"] += 1
        return
    j, pool = start, []
    while True:
        x,y = m,a
        k = 0
        while y < 2*x:
            if k == len(pool):
                while j < len(P) and gcd(P[j]+1,m) != 1:
                    j += 1
                assert j < len(P)
                pool.append((j,P[j]))
                j += 1
            p = pool[k][1]
            x,y = x*p,y*(p+1)
            if x > N:
                return
            k += 1
        i,p = pool.pop(0)
        if (2*m-a)*p >= a-2:
            size(m*p,a*(p+1),i+1)


if __name__ == '__main__':
    rank(1,1,0,25)
    size(1,1,0)
    for key,count in sorted(stats.items()):
        print(key,count)
    print("All branches certified.")
