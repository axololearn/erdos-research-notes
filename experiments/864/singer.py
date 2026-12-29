"""Controles finitos para las notas de Singer y desplazamientos.

Ejecutar python3 -B experiments/864/singer.py desde erdos-research.
No requiere bibliotecas externas. La construcción usa un polinomio primitivo
de grado 3d sobre el cuerpo primo para q=p^d. Los límites asintóticos no se
certifican aquí.
"""
from itertools import product
from collections import Counter
from math import sqrt,pi
from cmath import exp


def primes(n):
    divisors = []
    d = 2
    while d*d <= n:
        if n % d == 0:
            divisors.append(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        divisors.append(n)
    return divisors


def singer(p, d):
    q = p**d
    m = 3*d
    ord_ = q**3-1
    divs = primes(ord_)
    one = (1,)+(0,)*(m-1)
    var = (0,1)+(0,)*(m-2)

    def mul(a,b):
        z = [0]*(2*m-1)
        for j,x in enumerate(a):
            for k,y in enumerate(b):
                z[j+k] += x*y
        for j in range(2*m-2,m-1,-1):
            for k,h in enumerate(coef):
                z[j-m+k] -= z[j]*h
        return tuple(w%p for w in z[:m])

    def power(n):
        x,b = one,var
        while n:
            if n&1:
                x = mul(x,b)
            b = mul(b,b)
            n //= 2
        return x

    # Si var tiene orden q³−1, todos los elementos no nulos son potencias
    # de var, así que el cociente de polinomios ya es un cuerpo.
    for c0 in range(1,p):
        if any(pow((-1)**m*c0,(p-1)//z,p)==1 for z in primes(p-1)):
            continue
        for rest in product(range(p),repeat=m-1):
            coef = (c0,)+rest
            if power(ord_)==one and all(power(ord_//r)!=one for r in divs):
                break
        else:
            continue
        break
    else:
        raise ValueError('No se encontró el polinomio')
    v = q*q+q+1
    a,b,c = one,one,one
    u,vv = power(q),power(q*q)
    D = []
    for i in range(v):
        if all((x+y+z)%p==0 for x,y,z in zip(a,b,c)):
            D.append(i)
        a,b,c = mul(a,var),mul(b,u),mul(c,vv)
    assert len(D)==q+1
    assert len({(x-y)%v for x in D for y in D})==v
    return D


def equations(D,v,w):
    """Soluciones de a+b+c−d=w módulo v, con multiplicidad de posiciones."""
    dif = {(d-c)%v:(c,d) for c in D for d in D if c!=d}
    for a,b in product(D,repeat=2):
        r = (a+b-w)%v
        if r:
            yield a,b,*dif[r]
        else:
            for c in D:
                yield a,b,c,c


def check(q,D):
    v = q*q+q+1
    e = {x:exp(2j*pi*x/v) for x in D}
    exceptional = 0
    fixed = 0
    angular = 0
    integer = 0
    for w in {1,v//4,v//2,v-1}:
        a_count = Counter()
        d_count = Counter()
        phase = Counter()
        for a,b,c,d in equations(D,v,w):
            a_count[a]+=1
            d_count[d]+=1
            phase[a]+=e[b]*e[c]
            if a+b+c-d==w-v:
                integer += 1
                assert max(a,b,c)<=w and d>=v-w
                assert (v-w+2*a)+(v-w+2*b)+(v-w+2*c)==v-w+2*d
        assert all(a_count[a] in (q+1,2*q+1) for a in D)
        assert sum(a_count[a]!=q+1 for a in D)<=2
        assert all(d_count[d]<=2*(q+1) for d in D)
        exceptional += sum(abs(d_count[d]-q-1)>2*sqrt(q)+2 for d in D)
        assert sum(abs(d_count[d]-q-1)>2*sqrt(q)+2 for d in D)<=1
        fixed = max(fixed,max(abs(d_count[d]-q-1) for d in D))
        angular = max(angular,max(abs(phase[a]) for a in D))
    return exceptional,fixed,round(angular/sqrt(q),3),integer


def exceptional_counts(D,v):
    """Prueba la contabilidad de H₀ y W utilizando los cortes de tres entradas."""
    k = len(D)
    counts = Counter((a+b+c)%v for a,b,c in product(D,repeat=3))
    H = {t for t in range(v) if abs(counts[t]-k**3/v)>k/2}
    rows = [H & {(w+d)%v for d in D} for w in range(v)]
    bad = [r for r in rows if 4*len(r)>=k]
    mult = Counter(u for r in bad for u in r)
    W = len(bad)
    assert sum(t*(t-1) for t in mult.values())<=2*W*(W-1)
    assert (W*k/4)**2 <= len(H)*(W*k+2*W*W)
    return len(H),W


if __name__=='__main__':
    print('q salidas_atípicas desviación_máxima fase/√q ecuaciones_enteras |H₀| W')
    for p,d in [(2,3),(3,2),(13,1),(2,4),(3,3),(31,1),(43,1),(3,4),(97,1)]:
        q=p**d
        D=singer(p,d)
        print(q,*check(q,D),*exceptional_counts(D,q*q+q+1))
