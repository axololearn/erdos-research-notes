"""Independent exact inspection of records from heights.cpp or sign tables."""
from itertools import combinations
from collections import Counter
import sys

def checks(t,n=33):
    # Keep both longest length and a witness from each last edge.
    score,bad = 0,[]
    for a in range(n):
        upper,lower={},{}
        for k in range(a+1,n):
            for i in range(a,k):
                for T,s in ((upper,True),(lower,False)):
                    p=(a,) if i==a else max((T[j,i] for j in range(a,i)
                              if T[j,i] and t[j,i,k]==s),key=len,default=())
                    T[i,k]=p+(k,) if p else ()
            r=max((upper[i,k] for i in range(a,k)),key=len)
            q=max((lower[i,k] for i in range(a,k)),key=len)
            if len(r)+len(q)>=9:
                assert set(r)&set(q)=={a,k}
                bad.append(tuple(sorted(set(r+q))))
    return bad

def table(points):
    n=len(points)
    area={}
    for i,j,k in combinations(range(n),3):
        a,b,c=points[i],points[j],points[k]
        det=(b[0]-a[0])*(c[1]-a[1])-(c[0]-a[0])*(b[1]-a[1])
        assert det
        area[i,j,k]=det>0
    return area

if __name__=='__main__':
    points=sorted(tuple(map(int,line.split())) for line in open(sys.argv[1]))
    initial=table(points)
    states=Counter()
    maximum=(-1,None)
    for line in sys.stdin:
        r,i,h,d,*rest=line.split()
        if int(h)>1:continue
        p=None
        if len(rest)==1:
            state=dict(zip(initial,[c=='1' for c in rest[0]],strict=True))
        else:
            p=[(x,int(y)) for (x,_),y in zip(points,rest,strict=True)]
            state=table(p)
        assert sum(state[a]!=initial[a] for a in initial)==int(d)
        bad=checks(state)
        assert bool(bad)==bool(int(h))
        if int(d)>maximum[0]:maximum=(int(d),p)
        states[tuple(bad)]+=1
    print(len(states),states.most_common(5))
    print(maximum[0])
    if maximum[1]:
        for x,y in maximum[1]:print(x,y)
