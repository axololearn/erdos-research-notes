"""Control exacto de reflejos.md y el recuento de ventanas de fronteras.md.
Duplicar todas las coordenadas para usar tanto retículas enteras como semienteras.
Python 3.10 o posterior con aserciones activadas.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product

if not __debug__:
    raise RuntimeError('Se requieren aserciones activas')


def subsets(S):
    T=sorted(S)
    for k in range(len(T)+1):
        for s in combinations(T,k):
            yield frozenset(s)


def reflect(T):
    return frozenset(-u for u in T)


def admissible(T):
    observed=set()
    for u,v in combinations_with_replacement(T,2):
        if u+v and u+v in observed:
            return False
        observed.add(u+v)
    return True


def grid(r,parity):
    return {x for x in range(-r,r+1) if x%2==parity}


def best(r):
    """F(j) en la notación de reflejos. Doble radio j, diámetro físico j."""
    table=[0]*(r+1)
    for parity in (0,1):
        pts={x for x in grid(r,parity) if x>=0}
        for P in subsets(pts):
            S=P|reflect(P)
            if admissible(S):
                i=max(P,default=0)
                table[i]=max(table[i],len(S))
    for i in range(r):
        table[i+1]=max(table[i+1],table[i])
    return table


def windows(T,C,r,parity):
    # Sumar exactamente el doble de la forma cuadrática.
    for H in (1,2,3,5,7):
        n=Counter(x-2*j for x in T for j in range(H))
        c=Counter(x-2*j for x in C for j in range(H))
        act=sum(2*t*t-c[j]*c[j] for j,t in n.items())
        assert act<=H*(2*len(T)-len(C))+2*H*(H-1)


def test(r,parity,F):
    count=selections=shells=bad_edge=0
    for T in subsets(grid(r,parity)):
        if not admissible(T):
            continue
        count+=1
        C=T&reflect(T)
        U=T-C
        windows(T,C,r,parity)
        for W in subsets(U):
            triples={x+y+z for x,y,z in combinations_with_replacement(W,3)}
            pair=W|reflect(W)
            for positive in subsets({x for x in C if x>=0}):
                selections+=1
                K=positive|reflect(positive)
                assert admissible(K|pair)==triples.isdisjoint(K|pair)
            if triples.isdisjoint(pair):
                rest=C-(triples|reflect(triples))
                assert admissible(rest|pair)
        for R in range(1,r+1):
            K={x for x in C if abs(x)<=R}
            for sign in (-1,1):
                W={x for x in U if R<3*sign*x<=3*R}
                assert admissible(K|W|reflect(W))
                assert len(K)+2*len(W)<=F[R]
                full={x for x in U if R<=3*sign*x<=3*R}
                bad_edge+=not admissible(K|full|reflect(full))
                shells+=1
        L=-min(T|{0})
        R=max(T|{0})
        central=sum(-L<=3*x<=R for x in U)
        assert 2*len(T)<=F[L]+F[R]+2*central
    return count,selections,shells,bad_edge


if __name__=='__main__':
    F=best(14)
    print('F',F)
    for r,parity in product((8,11,14),(0,1)):
        print(r,parity,*test(r,parity,F))
