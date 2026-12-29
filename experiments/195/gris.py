"""Independent check of the cyclic 13-template and the first Gray chains."""
from itertools import combinations
import sys

P = (2,3,0,1)
T = (6,3,1,7,2,5,4,10,12,0,9,11,8)

def check(p,t):
    assert sorted(t)==list(range(13))
    assert all((a+c-2*b)%13 for a,b,c in combinations(p,3))
    for a,b in combinations(p,2):
        assert t.index((3*b-2*a)%13) < t.index((2*b-a)%13)
    for a in range(13):
        for q in range(1,13):
            i,j,k,l=[t.index((a+n*q)%13) for n in range(4)]
            assert not ((a in p or i<j) and j<k<l)

def words(k,plus):
    if k==0:return [],[0]
    f=lambda d:d if plus else 5-d
    low,c=words(k-1,True)
    high,d=words(k-1,False)
    assert c==d[::-1]
    h=c[-1]
    def group(i,w):return [f(i)+13*x for x in w]
    return group(2,high)+group(3,low)+group(0,[h])+group(1,[h]),group(3,c)+group(2,d)

def verify(p,c):
    assert len(p)==2*(len(c)-1)
    assert len(set(p+c))==len(p+c)
    pos={x:i for i,x in enumerate(p)}
    pairs=set()
    for x,y in zip(c,c[1:]):
        a,b=3*y-2*x,2*y-x
        assert pos[a]<pos[b] and (x-y)%2
        pairs.update([a,b])
    assert pairs==set(p)

if __name__=='__main__':
    check(P,T)
    check(tuple(5-x for x in P),tuple((5-x)%13 for x in T))
    for k in range(int(sys.argv[1])+1):
        a,c=words(k,True);b,d=words(k,False)
        assert len(c)==2**k and c==d[::-1]
        verify(a,c);verify(b,d)
        print(k,len(a),len(c))
