"""Certified upper bounds for the number of matching anchors on an even angular grid."""
from chords import cosine, roots, verify_pi, Q
from fractions import Fraction as F


def maximum(g):
    # origin of angles fixed, prescribed parity of an extra vertex.
    out = []
    for odd in (0,1):
        intervals=[]
        for h in range(odd,g+1,2):
            for k in range(2,g+1,2):
                pair = (tuple(2*x for x in cosine(F(h,2*g))),) if 6*k==2*g and h!=k else roots(2*g,h,k)
                for l,r in pair:
                    if r>0:
                        intervals.append((l,r,h))
        end=None
        mx=0
        score=0
        for l,r,h in sorted(intervals):
            if end is None or l>end:
                first = l
                score=0
                end=r
                seen=set()
            end=max(end,r)
            if h not in seen:
                seen.add(h)
                score+=1+(0<h<g)
            if score>10:
                assert g%60==0 and odd==0
                steps={F(30*t,g) for t in seen}
                if first>3*Q//2:
                    assert steps<={0,4,6,10,12,15,16}
                elif end<2*Q//3:
                    assert steps<={2,6,12,15,20,22,30}
                else:
                    raise ValueError((g,seen,first,end))
            mx=max(mx,score)
        out.append(mx)
    roots.cache_clear()
    return out


def required(a,s,J):
    return a*s-J-min(s*(s-1),(s*(s-1)+J)//2)


def audit(d):
    exceptions=[]
    for a in range(18,88):
        for s in range(1,a):
            if a+s<24 or 4*(s-1)>=a or (a+s)%2:
                continue
            J=a*( (a+s-2)//2-a//2 )
            if a%2:
                assert required(a,s,J)>s*d[2*a]  # regular
                proper=max(t for t in range(1,a) if a%t==0)
                J-=a-proper
            H=required(a,s,J)
            if H<=10*s:
                exceptions.append((a,s,H))
    assert exceptions==[(22,6,58)]
    assert required(22,6,41)>60
    assert [g for g in d if 22<=g<110 and d[g]>=10]==[60,84]
    print("Exceptional rows",exceptions)


if __name__=='__main__':
    verify_pi()
    d={}
    for g in range(16,440,2):
        e,o=maximum(g)
        print(g,e,o,flush=True)
        d[g]=max(e,o)
    audit(d)
