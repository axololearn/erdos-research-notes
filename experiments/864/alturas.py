"""Pruebas exactas para las secciones de altura y los dos niveles.

Uso desde la raíz: python3 -I -B experiments/864/alturas.py
No verifica por enumeración las estimaciones de Weil ni sus límites.
"""
from itertools import product

if not __debug__:
    raise RuntimeError('Hacen falta aserciones activas')


def singer(p,k):
    # Hallar por recorrido una regla de multiplicación por X que recorra
    # todos los vectores no nulos de dimensión 3k sobre F_p.
    q=p**k
    d=3*k
    v=q*q+q+1
    n=q**3-1
    unit=(1,)+(0,)*(d-1)
    for coeff in product(range(p),repeat=d):
        if not coeff[0]:
            continue
        powers=[unit]
        b=unit
        for _ in range(n):
            shift=(0,)+b[:-1]
            b=tuple((x+b[-1]*c)%p for x,c in zip(shift,coeff))
            if b==unit:
                break
            powers.append(b)
        if len(powers)==n and b==unit:
            break
    else:
        raise AssertionError((p,k))
    assert len(set(powers))==n
    D=[]
    for j in range(v):
        a,b,c=(powers[i*j%n] for i in (1,q,q*q))
        if all((x+y+z)%p==0 for x,y,z in zip(a,b,c)):
            D.append(j)
    assert len(D)==q+1
    assert {(x-y)%v for x in D for y in D if x!=y}==set(range(1,v))
    return v,D


def check_singer(p,k):
    q=p**k
    v,D=singer(p,k)
    sums={}
    for y,z in product(D,repeat=2):
        sums.setdefault((y+z)%v,[]).append((y,z))
    assert max(map(len,sums.values()))==2
    # Ecuación x+y+z-t=h. Fijando x, cada y determina (z,t)
    # salvo si existe y con x+y=h. El número de y que producen
    # una t dada es el tamaño de la fibra de la aplicación a la salida.
    regular=bad=0
    differences={(t-z)%v:(z,t) for z,t in product(D,repeat=2) if t!=z}
    for h in range(v):
        for x in D:
            if (h-x)%v in D:
                bad+=1
                continue
            regular+=1
            inv={y:differences[(x+y-h)%v] for y in D}
            assert all(inv[z]==(y,t) for y,(z,t) in inv.items())
            for t in D:
                candidates=[(y,z) for y,(z,w) in inv.items() if w==t]
                assert candidates==sums.get((h+t-x)%v,[])
    assert bad==(q+1)**2
    # Dos posibles retículas para el conjunto simétrico de igualdad.
    for parity in (0,1):
        B=[u for u in range(v+1,3*v+1)
           if u%2==parity and ((u-parity)//2)%v in D]
        T=sorted(B+[-b for b in B])
        assert len(T)==2*(q+1)
        nonzero=[x+y for j,x in enumerate(T) for y in T[j:] if x+y!=0]
        assert len(nonzero)==len(set(nonzero))
    print('q',q,'filas sin x+y=h',regular,'con x+y=h',bad)


def obey(P,M):
    # Funciones en intervalos abiertos unitarios con valores P/3 y M/3.
    # La suma de tres intervalos (x,x+1), (y,y+1), (z,z+1) corta
    # (t,t+1) si y sólo si t pertenece a {x+y+z,...,x+y+z+2}.
    # El menor z ocupado minimiza x+y+z, pero se prueban todos los z.
    for x,a in enumerate(P):
        for y,b in enumerate(P):
            for z,d in enumerate(M):
                if d and any(a+b+c>6 for c in P[x+y+z:x+y+z+3]):
                    return False
    return True


def check_levels():
    total=passed=tight=0
    for r,l in ((2,4),(3,3),(4,4)):
        for row in product(range(4),repeat=r+l):
            P=row[:r]
            M=row[r:]
            if not max(P) or not max(M):
                continue
            total+=1
            if not obey(P,M) or not obey(M,P):
                continue
            passed+=1
            assert sum(row)<=2*(r+l)
            for high in (3,):
                for low in (1,2):
                    small=sum(j>=low for j in row)
                    assert sum(j>=high for j in P)+small<=r+l
                    assert sum(j>=high for j in M)+small<=r+l
            tight+=sum(row)==2*(r+l)
    print('perfiles',total,'admisibles para (4)',passed,'igualdades en (6)',tight)


if __name__=='__main__':
    for p,k in ((2,1),(3,1),(2,2),(5,1),(7,1),(2,3),(3,2),(11,1),(13,1),(2,4)):
        check_singer(p,k)
    check_levels()
