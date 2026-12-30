"""Two C3 realizations of one order type across a saturation transition."""
from fractions import Fraction
from itertools import combinations as C
from rotated import points
from chains import table

A=[4197,228364,-142109,-31271,-33942,-350488,-16810548,6899740,
   -208525,-34799,230867,-12499,106685,-12813,-117246,-105859,
   108970,140949,6643693,-3897679]
B=A.copy()
B[14:16]=[-117171,-105991]

def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def dotcentre(p):return cross(p[21],p[7])
def seam():
    a,b=map(points,(A,B))
    t=Fraction(dotcentre(a),dotcentre(a)-dotcentre(b))
    assert 0<t<1
    print("seam",t)
    # Homogeneous scaling by the denominator, slope with respect to Dt.
    v=[x*t.denominator+(y-x)*t.numerator for x,y in zip(A,B)]
    d=[y-x for x,y in zip(A,B)]
    assert not dotcentre(points(v))
    assert max(abs(x) for p in points(v)+points(d) for x in p)<2**80
    return v,d

def edges_by_hex(s):
    n=30
    # Generate convex subsets in increasing label order.
    by={e:[0,0] for e in C(range(n),2)}
    def left(a,b,x):
        return s[tuple(sorted((a,b,x)))] ^ (a<x<b)
    def walk(H,start):
        if len(H)==6:
            sides=[]
            for a,b in C(H,2):
                signs={left(a,b,x) for x in H if x!=a and x!=b}
                if len(signs)==1:sides.append(((a,b),signs.pop()))
            assert len(sides)==6
            yield sides
        for i in range(start,n):
            if all(sum(s[t] for t in C((a,b,c,i),3))%2==0 for a,b,c in C(H,3)):
                assert len(H)<6,"old heptagon"
                yield from walk(H+(i,),i+1)
    count=0
    for sides in walk((),0):
        for e,onleft in sides:by[e][int(onleft)]|=1<<count
        count+=1
    print("hex",count)
    return by

def check(p,by):
    best=10**9
    intervals=0
    for h in by:
        u,v=h
        t=sub(p[v],p[u])
        ev={}
        mask={}
        for e,(right,left) in by.items():
            if e==h:continue
            i,j=e
            d=sub(p[j],p[i])
            a,b=cross(d,sub(p[u],p[i])),cross(d,t)
            if b:ev.setdefault(Fraction(-a,b),[]).append(e)
            else:assert a
            mask[e]=int((-b if b else a)<0)
        events=[ev[k] for k in sorted(ev)]
        for side in (0,1):
            # Three parallel bit planes for counts of visible sides.
            lo=mi=hi=0
            def insert(m):
                nonlocal lo,mi,hi
                hi^=lo&mi&m
                mi^=lo&m
                lo^=m
            def remove(m):
                nonlocal lo,mi,hi
                hi^=~lo&~mi&m
                mi^=~lo&m
                lo^=m
            sign=mask.copy()
            sign[h]=side
            for e,l in sign.items():insert(by[e][l])
            best=min(best,(lo&~mi&~hi).bit_count())
            intervals+=1
            for batch in events:
                for e in batch:
                    remove(by[e][sign[e]])
                    sign[e]^=1
                    insert(by[e][sign[e]])
                best=min(best,(lo&~mi&~hi).bit_count())
                intervals+=1
    print("intervals",intervals,"best",best,flush=True)
    return best

if __name__=='__main__':
    assert __debug__
    v,d=seam()
    s=table(points(v))
    by=edges_by_hex(s)
    M=2**400
    for q,zero in [(A,True),(B,False),
                   ([M*x-y for x,y in zip(v,d)],True),
                   ([M*x+y for x,y in zip(v,d)],False),(v,False)]:
        p=points(q)
        assert table(p)==s
        if zero:
            ext=table(p+[(0,0)])
            assert all(not all(sum(ext[t] for t in C((*tr,30),3))%2==0
                            for tr in C(h,3)) for h in C(range(30),6)
                       if all(sum(s[t] for t in C(w,3))%2==0 for w in C(h,4)))
        assert check(p,by)==(0 if zero else 9)
