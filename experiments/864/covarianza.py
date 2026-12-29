"""Control discreto de las desigualdades de perfiles de tercera-pareja.md.

Ejecutar python3 -I -B experiments/864/covarianza.py
No comprueba las cotas de caracteres ni la existencia de los perfiles.
"""
from itertools import product
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError('Hacen falta aserciones activas')


def profiles(W):
    # Una etiqueta no elegida, elegida en solo una rama o en ambas
    # con el mismo indice. Cada estado tiene masa en multiplos de 1/3.
    n=sum(W)
    for data in product(range(4),repeat=n):
        if sum(data)>3:
            continue
        i=iter(F(t,3) for t in data)
        prof=[]
        for w in W:
            p,q,r=next(i),0,0
            if w==3:
                q,r=next(i),next(i)
            prof.append((p+r,q+r,r))
        yield prof


def check(W):
    # 3 codifica ambas ramas disponibles, 1 sólo la primera.
    # En el ángulo reflejado se permutan las dos ramas, y los
    # índices se comparan en orden correspondiente j <-> -1-j.
    n=sum(F(1) if w==3 else F(1,2) for w in W)
    grid=list(profiles(W))
    terms=[]
    for P in grid:
        x=[(p+q)/2 for p,q,r in P]
        u=sum(p*p+q*q-r*r for p,q,r in P)
        terms.append((P,x,u,sum(x)))
    passed=negative=wrong_sign=0
    for (P,x,u,s),(Q,y,z,t) in product(terms,repeat=2):
        v=sum(p*g+q*h-r*l for (p,q,r),(g,h,l) in zip(P,Q))
        if max(u,z)+2*v>1:
            continue
        passed+=1
        gamma=sum(a*b*(1 if w==3 else 2) for a,b,w in zip(x,y,W))-s*t/n
        assert 3*(s+t)**2/(4*n)+2*gamma<=1
        negative+=gamma<0
        wrong_sign+=3*(s+t)**2>4*n
    print(W,'perfiles',len(terms)**2,'pasan',passed,
          'covarianza negativa',negative,'exceden sin corrección',wrong_sign)


if __name__=='__main__':
    for W in [(3,), (3,1), (3,3), (3,1,1)]:
        check(W)
