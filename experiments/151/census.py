"""Certificate checks for the link census at order 53. Run without -O."""
from color import pot
from links import *
from surplus import out
from status import upper, values
from flags import square
from wagner import check

def verify():
    assert __debug__
    census = Counter()
    core = []
    for n in range(4,12):
        tally=Counter()
        for line,a in graphs(n):
            tally['nonbip']+=1
            d = [b.bit_count() for b in a]
            if n>=8 and star(a)>7:
                continue
            tally['pass star']+=1
            if not pot(a):
                continue
            tally['rigid']+=1
            assert n>=8
            assert star(a)>=5  # Also used for beta at most ten.
            e=sum(d)-3*n
            census[n,e]+=1
            r=out(a)
            lb=[w(t) for t in d]
            hi=upper(a,lb)
            assert e<=1
            for i,t in enumerate(d):
                if t>=5: assert r[i]>=3
                if t>=6: assert r[i]>=4
                if n==8 and t>=4:
                    assert sum(d[j]==2 for j in values(a[i]))>=2
            A=[i for i in range(n) if d[i]==3 and r[i]<=1 and hi[i]>=2]
            mx=0
            for k in range(1,len(A)+1):
                if any(star(a,weights=[max(lb[i],2) if i in S else lb[i] for i in range(n)])<=7
                       for S in combinations(A,k)):
                    mx=k
            if n==8: assert max(d)<=4
            if n==8 and set(d)=={3}:
                assert line=='GCrb`o' and mx==2
                from itertools import permutations
                assert any(all(a[P[i]] == ((1<<P[(i-1)%8]) | (1<<P[(i+1)%8]) | (1<<P[(i+4)%8]))
                               for i in range(8)) for P in permutations(range(8)))
                assert all(any(a[w]&a[j]&~(1<<i) for w in values(a[i]) if w!=j)
                   for i in range(n) for j in values(a[i]))
            else:
                assert mx<=max(0,-e)
            if e>=0:
                print(line,'e',e,'degrees',''.join(map(str,sorted(d))),'capacity',mx)
                if any((d[i]==5 and hi[i]<=2) or (d[i]>=6 and hi[i]<=3) for i in range(n)):
                    continue
                core.append(line)
                if e==1:
                    assert sorted(d)==[3]*8+[4]
                    j=d.index(4)
                    assert hi==lb
                    assert all(r[i]>=2 for i in values(a[j]))
                elif n==8 and set(d)!={3}:
                    assert sorted(d)==[2]*2+[3]*4+[4]*2
                    assert all(all(d[j]==4 for j in values(b)) for i,b in enumerate(a) if d[i]==2)
                    assert all(all(d[j]!=4 for j in values(b)) for i,b in enumerate(a) if d[i]==4)
                elif n==10:
                    assert set(d)=={3} and set(hi)=={1} and set(r)=={2}
                else:
                    assert n==8 and set(d)=={3}
        print(n, [tally[t] for t in ('nonbip','pass star','rigid')])
    print('remaining',len(core))
    assert max(square((9,9,8,8),(4,u,c,3)) for u in range(2,12) for c in range(2,12))==25
    assert square((10,8,8,8),(3,3,3,3))<=25
    check()

if __name__=='__main__':
    verify()
