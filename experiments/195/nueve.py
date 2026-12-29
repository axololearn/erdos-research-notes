"""Check the nine-class nested pattern independently of the SAT search."""
from itertools import combinations
A=(0,1,3,2)
B=(3,2,7,0,5,6,8,1,4)
assert sorted(B)==list(range(9))
assert [(a,b,c) for a,b,c in combinations(A,3) if (a+c-2*b)%9==0]==[(0,1,2)]
for a,b in combinations(A,2):
    if (a,b)!=(1,2):
        assert B.index((3*b-2*a)%9)<B.index((2*b-a)%9)
for a in range(9):
    for q in range(1,9):
        i,j,k,l=[B.index((a+n*q)%9) for n in range(4)]
        assert not ((a in A or i<j) and j<k<l)
print('checked 72 steps, 5 pairs and the single ordered triple')
