"""Certificados finitos de plantilla y exponente, sin optimización ni flotantes."""
from itertools import combinations
from collections import Counter
from math import prod


def table():
    q=54
    A=(52,53,13,44,34,32,22,1,0)
    B=(50,32,14,44,49,25,8,52,26,13,40,22,42,20,47,24,7,34,10,37,
       38,31,43,16,11,4,2,28,5,29,46,35,23,41,9,36,1,45,19,3,6,
       33,39,51,21,53,17,27,15,0,18,30,12,48)
    assert len(set(A))==9 and sorted(B)==list(range(q))
    t={a:i for i,a in enumerate(B)}
    for i in range(q):
        for h in range(1,q):
            j,k,l=((i+h*z)%q for z in [1,2,3])
            assert not (t[j]<t[k]<t[l] and (i in A or t[i]<t[j]))
    for i,j in combinations(A,2):
        if (i,j) not in [(34,1),(22,0)]:
            assert t[(3*j-2*i)%q]<t[(2*j-i)%q]
    assert [(i,j,k) for i,j,k in combinations(A,3)
            if (i+k-2*j)%q==0]==[(52,53,0),(13,34,1),(44,22,0)]
    assert [(i,j) for i,j in combinations(A[:5],2)
            if (2*j-i)%q in [0,1,22]]==[(52,53),(13,34)]
    print(q*(q-1), 'inicios y pasos')


def entropy():
    weights=Counter()
    for u,b,n in [(0,-1,5),(0,0,6),(1,-1,5),(1,0,25),(2,0,12),(2,1,13),(3,1,5)]:
        weights[u,-b]+=n
        weights[u,b-u]+=n
    N=sum(weights.values())
    def cost(k):
        counts=Counter()
        for (u,v),w in weights.items():
            counts[v if k is None else u+k*v]+=w
        print(k,sorted(counts.values()))
        return prod(j**j for j in counts.values())
    # exp(N H_k) = N^N / cost(k)
    a=cost(4)
    for k in [0,1,None]:
        assert cost(k)**467 > a**250 * N**(217*N)


if __name__=='__main__':
    table()
    entropy()
