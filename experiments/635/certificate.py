"""Exact obstruction to a restricted *proof technique*, never to problem 635."""
from itertools import combinations

S=(168,196,216,252,264,280,308,312,324,336,360,364,408,432,440,476,520,528,612,624,680)
t=20
def odd_neighbors(y):
    return {y+s*d for d in range(t+1,y,2) if y%d==0 for s in (-1,1)}

def verify():
    assert all(not y%2 and y//(y&-y)>=t for y in S)
    slots=set.union(*(odd_neighbors(y) for y in S))
    assert len(S)==21 and len(slots)==20 and max(slots)==765
    for z in slots:
        for d in range(21,z+1,2):
            if z%d==0:
                assert not (z-d in S and z+d in S)
    bad=[(x,y) for x,y in combinations(S,2) if y-x>=t and y%(y-x)==0]
    assert (168,196) in bad
    print('size',len(S),'odd slots',len(slots),'first N',max(slots))
    print(sorted(slots))
    print('actual conflicts',len(bad),'first',bad[0])
if __name__=='__main__':
    verify()
