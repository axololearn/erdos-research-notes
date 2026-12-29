"""Proyecciones en dos cúbicas racionales. Uso: python3 -I -B experiments/864/curvas.py.

Compara las listas completas de fibras con dos fórmulas de discriminante.
La última casilla p de cada lista representa el infinito de la proyectiva.
"""
from collections import Counter
from itertools import combinations

if not __debug__:
    raise RuntimeError('El programa requiere aserciones activas')


def row(p,a,cusp,squares):
    # s=a, t=a^3 en la primera curva. s=a^2, t=a^3 en la cúspide.
    s=a*a%p if cusp else a
    t=a**3%p
    observed=[0]*(p+1)
    observed[p]=1  # infinito del parámetro en las dos normalizaciones
    for z in range(p):
        r=z*z%p if cusp else z
        w=z**3%p
        if z==a:
            value=3*t*pow(2 if cusp else 1,-1,p)%p
        elif r==s:
            value=p
        else:
            value=s*(t-w)*pow(s-r,-1,p)%p
        observed[value]+=1
    if cusp:
        def discr(y):
            return (y-t)*(y+3*t)%p
        ram={t,-3*t%p}
    else:
        def discr(y):
            return (4*y*pow(a,-1,p)-3*a*a)%p
        ram={-1,3*t*pow(4,-1,p)%p}  # -1 indica ramificación sobre infinito
    expected=[squares[discr(y)] for y in range(p)]+[2 if cusp else 1]
    assert observed==expected
    shifted=[x-1 for x in observed]
    assert sum(shifted)==0
    return shifted,ram


def test(p,cusp):
    squares=Counter(z*z%p for z in range(p))
    rows={a:row(p,a,cusp,squares) for a in range(1,p)}
    bad=peak=0
    for a,b in combinations(rows,2):
        va,ra=rows[a]
        vb,rb=rows[b]
        c=sum(x*y for x,y in zip(va,vb))
        common=ra & rb - {-1}
        if common:
            bad+=1
        if cusp:
            if not common:
                # Doble cubierta ramificada en cuatro puntos simples, género uno.
                assert c*c<=4*p
        else:
            expected=(squares[a*b%p]-1)*(p-1 if common else -1)
            assert c==expected
        if not common:
            peak=max(peak,abs(c))
    # Para cada ancla y cada valor de ramificación no nulo hay a lo sumo
    # seis anclas con ese valor en el caso de la cúspide y tres en el otro.
    assert 2*bad<=(p-1)*(12 if cusp else 3)
    return bad,peak


if __name__=='__main__':
    for p in (7,11,13,17,19,31,41,53,71,97,127,191):
        print(p,*test(p,False),*test(p,True))
