"""Prueba finita de las fórmulas para la cubierta de Ruzsa.
Desde la raíz de investigación: python3 -B experiments/864/doble.py
"""
from collections import Counter,defaultdict
from itertools import product


def paths():
    for side in (0,1):
        # posiciones a,b,c,d,e,f en ese orden
        edges=[(1,2),(2,3),(0,4),(4,5)]
        edges.append((0,2) if side==0 else (1,4))
        for flags in product((0,1),repeat=6):
            if any(flags):
                assert sum(flags)-sum(flags[x]*flags[y] for x,y in edges)>=1


def trial(p,k,s):
    nonzero=range(1,p)
    inv=[0]+[pow(x,-1,p) for x in nonzero]
    squares=Counter(x*x%p for x in range(p))
    def chi(x):
        return squares[x%p]-1
    def P(c,d):
        return ((c+d-2*s)**2-4*k*k*inv[(c*d)%p])%p

    # Enumeración por igualdad de las tres sumas en H.
    one=defaultdict(list)
    two=defaultdict(list)
    three=defaultdict(list)
    for x,y in product(nonzero,repeat=2):
        one[k*x*inv[y]%p,(x-y+s)%p].append((x,y))
        two[x*y%p,(x+y)%p].append((x,y))
        three[k*k*inv[x*y%p]%p,(2*s-x-y)%p].append((x,y))
    cd=Counter()
    bc=Counter()
    ac=Counter()
    n=0
    for key in one.keys() & two.keys() & three.keys():
        if key[0]==k:
            continue
        assert len(one[key])==1 and len(two[key])<=2 and len(three[key])<=2
        for (a,b),(c,d),(e,f) in product(one[key],two[key],three[key]):
            assert (a*k-b*c*d)%p==0 and (c*d*e*f-k*k)%p==0
            cd[c,d]+=1
            bc[b,c]+=1
            ac[a,c]+=1
            n+=1
    for c,d in product(nonzero,repeat=2):
        if c*d%p==k or (c+d-s)%p==0:
            assert cd[c,d]==0
        else:
            assert cd[c,d]==1+chi(P(c,d))
    for c in nonzero:
        if c*(s-c)%p==k:
            continue
        for b in nonzero:
            d=k*(b+c-s)*inv[(b*c-k)%p]%p
            expected=0 if not d or c*d%p==k else 1+chi(P(c,d))
            assert bc[b,c]==expected
        if c==s:
            continue
        for a in nonzero:
            roots=[d for d in nonzero if (d*d+(c-s-a)*d+k*a*inv[c])%p==0]
            delta=(c-s-a)**2-4*k*a*inv[c]
            assert len(roots)==1+chi(delta)
            assert ac[a,c]==1+chi(delta)+sum(chi(P(c,d)) for d in roots)
    return n


if __name__=='__main__':
    paths()
    for p in (3,5,7,11,13,17,19):
        cases=[trial(p,k,s) for k in range(1,p) for s in range(p)]
        print(p,len(cases),sum(cases),min(cases),max(cases))
