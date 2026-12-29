"""Chequeo de (1) de rectas.md en grupos cíclicos, sin plantilla de Ruzsa.

Se recorren D, X, S arbitrarios. Para cada D,X se maximiza el tamaño de
M en D cuyas diferencias no nulas evitan X-X. No se exigen las demás
condiciones de las clases B,C, innecesarias en el lema.
"""

from itertools import combinations_with_replacement, product

if not __debug__:
    raise RuntimeError('Hacen falta las aserciones')


def test(n):
    sets=range(1<<n)
    vertices=[[i for i in range(n) if A>>i&1] for A in sets]
    def bits(values):
        return sum(1<<x for x in set(values))
    neg=[bits(-x%n for x in vertices[A]) for A in sets]
    add=[[bits((x+y)%n for x,y in product(vertices[A],vertices[B]))
          for B in sets] for A in sets]
    delta=[add[A][neg[A]] & ~1 for A in sets]
    cover=[[add[S][D] | neg[add[S][D]] for D in sets] for S in sets]
    tests=nonempty=0
    for X in sets:
        sums=[(a+b)%n for a,b in combinations_with_replacement(vertices[X],2)
              if (a+b)%n]
        if len(sums)!=len(set(sums)):
            continue
        mx=[]
        for D in sets:
            if delta[D] & delta[X]:
                mx.append(max(mx[D ^ (1<<x)] for x in vertices[D]))
            else:
                mx.append(D.bit_count())
        for S in sets:
            cost=2*S.bit_count()+(delta[S]&delta[X]).bit_count()
            cost+=(delta[S]&add[X][X]).bit_count()
            for D in sets:
                Y=X & cover[S][D]
                lhs=2*Y.bit_count()-(Y&neg[Y]).bit_count()+2*mx[D]
                assert lhs<=2*(D.bit_count()+cost)
                tests+=1
                nonempty+=bool(Y)
    return tests,nonempty


if __name__=='__main__':
    for n in range(2,9):
        print(n,*test(n))
