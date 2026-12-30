"""Realise each simultaneous choice by exact integer coordinates."""
from pathlib import Path
from itertools import combinations
import sys
from grupos import sources,polygons,area

def emit(p,choices):
    by={i:(j,s,u,v) for i,j,s,u,v in choices}
    assert len(by)==len(choices)
    # One scale for selecting sectors, one for bending the local chains.
    for M in (10**k for k in range(1,60)):
        clusters=[]
        for i,(a,b) in enumerate(p):
            if i not in by:
                clusters.append([(0,0)])
                continue
            j,s,u,v=by[i]
            assert j!=i and min(u,v)==2
            x,y=p[j][0]-a,p[j][1]-b
            e=2*s-1
            dx,dy=M*x+e*y,M*y-e*x
            w=1 if u>=v else -1
            clusters.append([(M*M*dx*t-w*dy*t*t,M*M*dy*t+w*dx*t*t) for t in range(max(u,v))])
        if all(area(q,r,(q[0]+x-a,q[1]+y-b))*(2*((s if k==j else area(p[i],p[j],(x,y))>0))-1)>0
            for i,(j,s,u,v) in by.items() for a,b in [p[i]] for q,r in combinations(clusters[i],2)
            for k,(x,y) in enumerate(p) if i!=k):
            break
    else:raise ArithmeticError
    # A third scale controls the diameters of the clusters.
    # Recheck the orientation for each of the three kinds of triples.
    for d in (10**k for k in range(1,200)):
        P=[((d*a+x,d*b+y),i) for i,(a,b) in enumerate(p) for x,y in clusters[i]]
        def ok(q,i,r,j,t,k):
            sign=area(q,r,t)
            if i==k:return sign!=0
            if i==j:
                a,b=p[i]
                return sign*area(q,r,(q[0]+p[k][0]-a,q[1]+p[k][1]-b))>0
            if j==k:return ok(r,j,t,k,q,i)
            return sign*area(p[i],p[j],p[k])>0
        if all(ok(q,i,r,j,t,k) for (q,i),(r,j),(t,k) in combinations(P,3)):
            return M,d,[q for q,i in P]
    raise ArithmeticError

if __name__=="__main__":
    assert __debug__
    bases=dict(sources(sys.argv[1]))
    out=Path(sys.argv[2])
    stored={}
    for row in Path(__file__).with_name('pendientes.txt').read_text().splitlines():
        if row[0].isdigit():stored[key].append(tuple(map(int,row.split())))
        else:key=row;stored[key]=[]
    for key,plan in stored.items():
        M,d,P=emit(bases[key],plan)
        assert len(P)==32
        H=polygons(P)
        print(key,M,d,sum(len(q)==6 for q in H),len(set(x for x,y in P)),flush=True)
        (out/(key+'.txt')).write_text(''.join(f"{x} {y}\n" for x,y in P))
