"""Reproducir las dos tablas de la construcción de demora."""
from itertools import combinations


def check(q, A, B, exception, triple):
    assert sorted(B)==list(range(q))
    assert len(A)==len(set(A))
    r={i:j for j,i in enumerate(B)}
    for i in range(q):
        for step in range(1,q):
            j,k,l=((i+h*step)%q for h in (1,2,3))
            assert not (r[j]<r[k]<r[l] and (i in A or r[i]<r[j]))
    for i,j in combinations(A,2):
        if (i,j)!=exception:
            assert r[(3*j-2*i)%q]<r[(2*j-i)%q]
    assert [(i,j,k) for i,j,k in combinations(A,3) if (i+k-2*j)%q==0]==[triple]
    print(q, q*(q-1), len(A)*(len(A)-1)//2-1, triple)


if __name__=="__main__":
    check(9, (0,1,3,2), (3,2,7,0,5,6,8,1,4), (1,2), (0,1,2))
    check(36, (35,30,23,21,15,1,0),
          (5,3,21,0,29,30,15,33,18,8,26,13,17,24,10,27,28,9,
           14,32,12,2,20,6,4,16,22,34,23,35,11,1,7,25,19,31),
          (15,0), (30,15,0))
