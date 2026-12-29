"""Exact coefficient verification for prime k+1 < 53. Run with python3 -B."""
from triples import delta, patterns
from math import factorial,comb
from collections import defaultdict


def advance(P):
    Q = defaultdict(int)
    for (a,b,c,d,e,f,g,h), coeff in delta().items():
        for (i,j,l,m,n,r,s,t), value in P.items():
            Q[a+i,b+j,c+l,d+m,e+n,f+r,g+s,h+t] += coeff*value
    return Q


def nonnegative(k,P):
    p = k+1
    facts = list(map(factorial,range(k+1)))
    rows = list(comb(k,j) for j in range(k+1))
    cnt = zero = 0
    for v in patterns(k):
        assert v in P
        cnt += 1
        D = P[v]
        a,b,c,d,e,f,g,h = v
        s,t,u = b+f,b+d,c+d
        # bit 0 is A, bit 1 B, bit 2 C
        M = facts[k]**2
        for j in v:
            M //= facts[j]
        Hs,Ht,Hu = (M//rows[w]*(-1)**w for w in (s,t,u))
        for x,y,z in ((k,k,k),(k,-1,-1),(-1,k,-1),(-1,-1,k),(-1,-1,-1)):
            num = M+x*Hs+y*Ht+z*Hu+(x*y-z)*D
            value,r = divmod(num,p*p)
            assert not r and value>=0, (k,v,x,y,z,num)
            forbidden = any((L==k and d in (1,k-1)) or (L!=k and d in (0,k))
                            for L,d in ((x,s),(y,t),(z,u)))
            assert k<10 or (value==0) == forbidden, (k,v,x,y,z,value)
            if value==0:
                zero+=1
    assert cnt == len(P)
    print(k,cnt,5*cnt,zero,flush=True)


def main():
    assert __debug__
    P = {(0,)*8:1}
    for k in range(2,52,2):
        P=advance(P)
        if all((k+1)%d for d in range(2,k+1)):
            nonnegative(k,P)


if __name__=='__main__':
    main()
