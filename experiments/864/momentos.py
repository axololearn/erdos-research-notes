"""Modelo finito de momentos reales con signos, sin dependencias.
Uso desde la raíz de investigación: python3 -B experiments/864/momentos.py
"""
from cmath import exp, pi
from itertools import product, combinations_with_replacement
from random import Random
from math import prod


def validate(m, q, parity):
    rng=Random(1000*m+10*q+parity)
    # Coordenadas dobles de posición y de clase.
    pts=[(2*l-m+1,2*a+parity) for l in range(m) for a in range(q)]
    index={p:i for i,p in enumerate(pts)}
    n=m*q
    fs=[]
    for _ in range(3):
        u=[rng.randint(-3,3)+1j*rng.randint(-2,2) for _ in pts]
        f=[(u[i]+u[index[-x,(-a)%(2*q)]].conjugate())/2 for i,(x,a) in enumerate(pts)]
        fs.append(f)
    def cov(i,j):
        return sum(x*y.conjugate() for x,y in zip(fs[i],fs[j]))/n
    quartets=[]
    for i,j,k in product(range(n),repeat=3):
        s=-sum(pts[z][0] for z in (i,j,k))
        b=-sum(pts[z][1] for z in (i,j,k))%(2*q)
        l=index.get((s,b))
        if l is not None:
            quartets.append((i,j,k,l))
    def theory(t):
        if len(t)==2:
            return cov(*t)
        if len(t)!=4:
            return 0
        i,j,k,l=t
        gaussian=cov(i,j)*cov(k,l)+cov(i,k)*cov(j,l)+cov(i,l)*cov(j,k)
        scale=sum(prod(fs[r][a] for r,a in zip(t,v)) for v in quartets)/n**3
        return gaussian-2*scale
    tuples=[t for d in range(1,5) for t in combinations_with_replacement(range(len(fs)),d)]
    obs={t:0.0 for t in tuples}
    for shift in (0,0.5):
        def coeff(f,j,r):
            v=sum(y*exp(1j*pi*((j+shift)*x/m+r*a/q)) for y,(x,a) in zip(f,pts))/n
            assert abs(v.imag)<1e-12
            return v.real
        basis=[[coeff(f,j,r) for j in range(m) for r in range(q)] for f in fs]
        for eps in product((-1,1),repeat=n):
            vals=[sum(x*y for x,y in zip(c,eps)) for c in basis]
            for t in obs:
                obs[t]+=prod(vals[i] for i in t)/(2**(n+1))
    error=max(abs(obs[t]-theory(t)) for t in tuples)
    assert error<1e-8, error
    return len(tuples),error


if __name__=='__main__':
    for m,q in [(4,1),(5,2),(3,3),(4,3)]:
        for parity in (0,1):
            count,error=validate(m,q,parity)
            print(m,q,parity,count,'%.3g'%error)
