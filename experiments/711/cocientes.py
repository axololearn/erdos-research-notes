"""Pruebas enteras de las identidades en divisores.md y cocientes.md.

Ejecutar python3 -I -B experiments/711/cocientes.py. No se presupone fallo de Hall.
Los momentos se proyectan exactamente por ortogonalidad, sin punto flotante.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import gcd, prod

if not __debug__:
    raise RuntimeError("Activar las aserciones")


def indices(T, h):
    return [j for j in range(-T, T+1) if j and 1 <= abs(j-h) <= T]


def factors(js, h):
    n = len(js)
    ds = [gcd(j,h) for j in js]
    left = [abs(j)//d for j,d in zip(js,ds)]
    right = [abs(j-h)//d for j,d in zip(js,ds)]
    assert prod(left) == prod(right)
    u,v = left[:],right[:]
    table = [[1]*n for _ in range(n)]
    for i,j in product(range(n), repeat=2):
        a = gcd(u[i],v[j])
        table[i][j]=a
        u[i]//=a
        v[j]//=a
    assert u==v==[1]*n
    assert all(table[i][i]==1 for i in range(n))

    def scale(k):
        return 1 << (k.bit_length()-1)

    cost=1
    for i in range(n):
        col=[row[i] for row in table]
        row=table[i]
        assert prod(row)==left[i] and prod(col)==right[i]
        x=prod(scale(a) for a in row[i+1:])
        y=prod(scale(a) for a in col[i+1:])
        cost*=min(x,y)
        e=1 if js[i]>0 else -1
        f=1 if js[i]>h else -1
        if x<=y:
            other=f*(e*prod(row)-h//ds[i])
            assert other==prod(col)
        else:
            other=e*(h//ds[i]+f*prod(col))
            assert other==prod(row)
    assert cost**2<=prod(left)


def moment(T,h,s,primes):
    J=indices(T,h)
    assert set(J)=={h-j for j in J}
    exact=0
    divisible=Counter()
    for js in product(J, repeat=2*s):
        diff=prod(js)-prod(j-h for j in js)
        if not diff:
            exact+=1
            factors(js,h)
        else:
            assert abs(diff)<=2*T**(2*s)
            for p in primes:
                if diff%p==0:
                    divisible[p]+=1
    halves=Counter(Fraction(prod(js),prod(j-h for j in js))
                   for js in product(J,repeat=s))
    assert sum(n*n for n in halves.values())==exact
    for p in primes:
        projected=Counter()
        for ratio,n in halves.items():
            projected[ratio.numerator*pow(ratio.denominator,-1,p)%p]+=n
        assert sum(n*n for n in projected.values())==exact+divisible[p]
    return exact,sum(divisible.values())


def labels(D,L):
    starts={p:(p*p % 19)-4*p for p in D}
    A=set(a+i*p for p,a in starts.items() for i in range(L))
    assert max(A)-min(A)<min(p*q for p in D for q in D if p!=q)
    T=8
    registered=set()
    for q in D:
        for t in (1,2,3):
            groups=defaultdict(list)
            for x in sorted(A):
                groups[x%(t*q)].append(x)
            for xs in groups.values():
                if len(xs)<3:
                    continue
                for x in xs:
                    for y in xs:
                        if x>=y:
                            continue
                        z=next(u for u in xs if u not in (x,y))
                        h=(y-x)//(q*t)
                        j=(z-x)//(q*t)
                        assert h*z==(h-j)*x+j*y
                        assert (x,y,h) not in registered
                        registered.add((x,y,h))
                        assert all((j*(y-a)-(j-h)*(x-a))%p==0
                                   for p,a in starts.items() if (z-a)%p==0)
    # Comparar la ortogonalidad expandida con las congruencias por separado.
    fixed=grouped=0
    for p,a in starts.items():
        for g in range(1,T+1):
            pairs=Counter((x%g,(x-a)%p) for x in A if (x-a)%p)
            terms=[(x,y) for x in A for y in A
                   if (x-y)%g==0 and (x-a)%p and (y-a)%p]
            for h in range(g,T+1,g):
                J=indices(T,h)
                direct=sum((j*(y-a)-(j-h)*(x-a))%p==0
                           for x,y in terms for j in J)
                via=Counter()
                for (b,v),m in pairs.items():
                    for j in J:
                        via[b,j*v*pow(j-h,-1,p)%p]+=m
                assert sum(m*pairs[c] for c,m in via.items())==direct
                if g==h:
                    fixed+=direct
            expanded=Counter()
            for (b,v),m in pairs.items():
                for j in range(-T,T+1):
                    if j:
                        expanded[b,j%g,j*v%p]+=m
            # La suma por diferencia positiva contabiliza sólo h<=T.
            # Para (6) se incluyen también ambas orientaciones, h=0 y h>T.
            direct=sum((j*(y-a)-k*(x-a))%p==0
                       for x,y in terms for j in range(-T,T+1)
                       for k in range(-T,T+1) if j and k and (j-k)%g==0)
            assert direct==sum(m*m for m in expanded.values())
            grouped+=direct
    return len(registered),fixed,grouped


if __name__=="__main__":
    print("registros y soluciones de congruencias",labels((23,29,31,37),9))
    total=Counter()
    for s,T in ((1,16),(2,8),(3,5)):
        for h in range(1,T+1):
            a,b=moment(T,h,s,(23,29,31,37))
            total["racionales"]+=a
            total["adicionales modulares"]+=b
    print(dict(total))
