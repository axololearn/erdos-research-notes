"""Comprobación exacta de los recuentos en notes/711/colas.md.

Ejecutar python3 -I -B experiments/711/colas.py
No supone que la unión sea pequeña ni deduce nada sobre el umbral asintótico.
"""
from collections import defaultdict,Counter
from itertools import product,permutations
from math import gcd

if not __debug__:
    raise RuntimeError('Se necesitan las aserciones activas')


def prime(t):
    return t>1 and all(t%r for r in range(2,int(t**.5)+1))


def check(D, starts, L, threshold):
    AP={p:tuple(a+i*p for i in range(L)) for p,a in zip(D,starts)}
    deg=Counter(x for line in AP.values() for x in line)
    A={x for x,t in deg.items() if t>=threshold}
    assert all(prime(p) and p>max(2,L) for p in D)
    assert max(deg)-min(deg)<min(p*q for p,q in permutations(D,2))
    classes=defaultdict(list)
    for x,p in product(A,D):
        classes[p,x%p].append(x)
    energy=sum(len(xs)**2 for xs in classes.values())
    assert energy<=len(A)*(len(D)+len(A)-1)
    near=defaultdict(list)
    for q,line in AP.items():
        for y in line:
            near[y].append(q)
    classes2=Counter()
    pairs=set()
    moments=Counter()
    for p,line in AP.items():
        for x in line:
            for q in near[x]:
                if p==q:
                    continue
                for w in AP[q]:
                    z=(x+w)//2
                    if x==w or x+w!=2*z or not {x,z,w}<=A:
                        continue
                    tag=(p,z,w)
                    assert tag not in pairs
                    pairs.add(tag)
                    assert (2*z-w-line[0])%p==0
                    classes2[p,z%p]+=1
                    moments[p,w]+=1
    for (p,w),count in moments.items():
        assert count<=len(classes[p,(w+AP[p][0])*pow(2,-1,p)%p])
    for R in range(1,L+2):
        tail=sum(len(xs)**2 for xs in classes.values() if len(xs)>=R)
        paths=sum(v for (p,c),v in classes2.items() if len(classes[p,c])>=R)
        assert paths<=2*tail and len(pairs)-paths<=(R-1)*len(moments)
    ratios=Counter()
    for a,b,c in permutations(A,3):
        h,j=b-a,c-a
        g=gcd(h,j)
        h,j=h//g,j//g
        if h<0:
            h,j=-h,-j
        if max(h,abs(j))<=L:
            ratios[h,j]+=deg[a]
    assert max(ratios.values(),default=0)<=energy
    return len(deg),len(A),len(pairs),len(moments),energy


def exhaustive():
    D=(5,7,11)
    tested=0
    best=None
    for starts in product(*(range(d) for d in D)):
        for P in (1,2):
            val=check(D,starts,3,P)
            if P==1 and (best is None or val[0]<best[0]):
                best=(val[0],starts,val)
            tested+=1
    print('pruebas',tested,'menor unión, inicios y conteos',best)


def group():
    # Verifica el lema de agrupación para todas las subclases de 14 índices.
    cnt=0
    for n in range(8,15):
        for mask in range(1<<n):
            if mask.bit_count()<8:
                continue
            S=[i for i in range(n) if mask>>i&1]
            m=len(S)
            for R in range(8,m+1):
                for t in range(2,R//4+1):
                    if 8*t<R or not prime(t):
                        continue
                    matched=set()
                    for a,b,c in permutations(S,3):
                        if (b-a)%t or (c-a)%t:
                            continue
                        h,j=(b-a)//t,(c-a)//t
                        assert h*c==(h-j)*a+j*b and h and j and h!=j
                        assert max(abs(h),abs(j))*R<=8*(n-1)
                        matched.add((a,b))
                    assert 2*t*len(matched)>=m*m
                    cnt+=1
    print('agrupaciones verificadas',cnt)


if __name__=='__main__':
    exhaustive()
    D=(17,19,23,29,31,37)
    for P in (1,2):
        print('alrededor de cero, umbral',P,check(D,[-4*d for d in D],9,P))
        print('inicios cuadráticos, umbral',P,check(D,[d*d%41 for d in D],9,P))
    group()
