"""Pruebas de contabilidad de signos y de los núcleos de mezcla.
Desde erdos-research, python3 experiments/864/acarreos.py
"""
from itertools import product
from cmath import exp,pi


def signos():
    """Verifica cobertura cuando cada posición admite ambos signos, uno o ninguno."""
    casos = 0
    for s in [1,-1]:
        for states in product([(),(-1,),(1,),(-1,1)], repeat=4):
            if any(u+v+w+s*t==0 for u,v,w,t in product(*states)):
                continue
            d = [2-len(st) for st in states]  # duplicamos déficits
            assert max(d)==2 or d.count(1)>=3
            for k in range(1,4):
                x = d[0]+d[k]
                y = sum(d)-x
                assert 3*x*y<=8*(x+y-2)
                casos+=1
    return casos


def mezcla(p,ell,eps,kind,coeff,rhs):
    """Comprueba (II) con dos coordenadas pesadas y compara todos los núcleos."""
    g = next(x for x in range(2,p) if len({pow(x,i,p) for i in range(p-1)})==p-1)
    logs = {pow(g,ell*i,p):i for i in range((p-1)//ell)}
    q = list(logs)
    h = len(q)
    inv = {x:pow(x,-1,p) for x in q}
    A,B,C,D = coeff
    left = {a for a in q if a%3}
    right = {b for b in q if b < 2*p/3}
    f = {c:exp(2j*pi*(logs[c]/h+C*c/p)) for c in q}
    exact = 0
    fourier = 0j
    for a,b in product(left,right):
        rhs2 = (rhs-A*a-B*b)%p
        solutions = set()
        for c in q:
            if kind=='linear':
                d = a*b*c%p
            else:
                d = inv[a]*pow(b,eps,p)*inv[c]%p
            if (C*c+D*d-rhs2)%p==0:
                solutions.add(c)
        if kind=='linear':
            den = (C+D*a*b)%p
            expected = {c for c in q if c*den%p==rhs2}
        else:
            k = inv[a]*pow(b,eps,p)%p
            delta = (rhs2*rhs2-4*C*D*k)%p
            expected = {c for c in q if pow(2*C*c-rhs2,2,p)==delta}
        assert solutions==expected
        exact += len(solutions)
        fourier += sum(f[c] for c in solutions)
    main = len(left)*len(right)/ell
    return exact,round(main,2),round(abs(fourier),2)


if __name__=='__main__':
    print('Casos de cobertura por signos comprobados',signos())
    print('p ℓ ε tipo total principal |frecuencia 1|')
    for p,ell in [(43,1),(97,2),(223,3),(401,4),(601,6)]:
        for eps,kind in [(1,'linear'),(1,'quadratic'),(-1,'quadratic')]:
            print(p,ell,eps,kind,*mezcla(p,ell,eps,kind,(1,3,8,12),14))
