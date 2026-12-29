"""Verify the seven-residue template and the concrete nested prefix."""
from itertools import combinations
A=(0,1,3)
B=(3,2,6,4,0,5,1)
assert sorted(B)==list(range(7))
assert all((a+c-2*b)%7 for a,b,c in combinations(A,3))
for a,b in combinations(A,2):
    assert B.index((3*b-2*a)%7)<B.index((2*b-a)%7)
for a in range(7):
    for q in range(1,7):
        i,j,k,l=[B.index((a+n*q)%7) for n in range(4)]
        assert not ((a in A or i<j) and j<k<l)
print('template: 42 progressions and 3 forced pairs')
for m in range(1,45):
    if m%7==0:continue
    X=[0];P=[]
    for i in range(64):
        x=X[-1]
        r=(i+1)**2%m
        q=next(q for q in range(1,7*m+1,7) if (x+7**i*q)%m==r)
        y=x+7**i*q
        X.append(y)
        P.extend([3*x-2*y,2*x-y])
        assert (y-x)//7**i%7==1
        assert len(set(P+X))==len(P+X)
print('residue tests through m=44 at 64 levels')
