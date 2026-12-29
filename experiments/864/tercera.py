"""Verificaciones de tercera.md, pares-ordenados.md y direcciones.md en retículas finitas.
Uso desde la raíz: python3 -B experiments/864/tercera.py
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product


if not __debug__:
    raise RuntimeError('Las comprobaciones requieren aserciones activas')


def universe(p):
    return list(product(range(1,p),range(p)))


def plus(a,b,p):
    return a[0]*b[0]%p, (a[1]+b[1])%p


def minus(a,p):
    return pow(a[0],-1,p), (-a[1])%p


def graph(p):
    return [(i,i) for i in range(1,p)]


def slope(u,v,p):
    if u[0]==v[0]:
        return None
    return (u[1]-v[1])*pow(u[0]-v[0],-1,p)%p


def excess(X,u,p):
    return len(X)-1-len({slope(u,v,p) for v in X if v!=u})


def affine(p):
    """Prueba todas las cuerdas y las gráficas de direcciones.md."""
    H=universe(p)
    count=total=0
    for u,v in product(H,repeat=2):
        if u[0]==v[0] or u[1]==v[1]:
            continue
        Y=u[0]*slope(u,v,p)%p
        Z=v[0]*slope(u,v,p)%p
        inv=minus(u,p)
        assert Z==inv[0]*slope(inv,minus(v,p),p)%p
        assert plus((Y,Y),minus((Z,Z),p),p)==plus(u,minus(v,p),p)
        count+=1
    for a,b,c in product(range(1,p),range(p),range(1,p)):
        X={(s,(a*s+b+c*pow(s,-1,p))%p) for s in range(1,p)}
        inv={minus(u,p) for u in X}
        for S in X,inv:
            assert all(excess(S,u,p)==0 for u in S)
        diffs=Counter(plus(u,minus(v,p),p) for u,v in product(X,repeat=2) if u!=v)
        assert max(diffs.values())<=2
        if c==p-a and b==0:
            assert inv==X
        total+=1
    return count,total


def correlations(p):
    H=universe(p)
    D=graph(p)
    weights=Counter(plus(a,b,p) for a,b in product(D,repeat=2))
    squares=Counter(i*i%p for i in range(p))
    rows=[]
    for r,t in H:
        row=[]
        for u in range(1,p):
            delta=((t-u)**2-4*r*pow(u,-1,p))%p
            expected=squares[delta]
            actual=weights[plus((r,t),minus((u,u),p),p)]
            assert expected==actual
            row.append(actual-1)
        rows.append(row)
    # Polinomio de grado 6 no cuadrado y una posición en cero retirada.
    rho=max(abs(sum(a*b for a,b in zip(u,v))) for u,v in combinations(rows,2))
    assert (rho-1)**2<=25*p
    return len(H),rho


def exhaustive(p):
    """Enumera todas las T admisibles por adición de una marca en orden."""
    H=universe(p)
    D=graph(p)
    weights=Counter(plus(a,b,p) for a,b in product(D,repeat=2))
    pairs=[(1,d) for d in D]+[(2,minus(d,p)) for d in D]+[(0,h) for h in H]
    zero=(0,(1,0))
    def sum3(u,v):
        return ((u[0]+v[0])%3,plus(u[1],v[1],p))
    def neg(A):
        return {minus(d,p) for d in A}
    def diff(A,B):
        return {plus(u,v,p) for u,v in product(A,neg(B))}
    def count(U,Z):
        return sum(weights[plus(u,v,p)] for u,v in product(neg(U),Z))
    def check(T):
        B={u for a,u in T if a==1}
        C=neg({u for a,u in T if a==2})
        X={u for a,u in T if a==0}
        A=B & C
        Z=X & neg(X)
        Y1=diff(X,B)
        Y2=diff(neg(X),C)
        Y3=diff(B,neg(C))
        assert len(Y1)==len(B)*len(X)
        assert len(Y2)==len(C)*len(X)
        assert Y1 & Y2==diff(Z,A)
        assert (Y1 | Y2).isdisjoint(Y3)
        total=sum(weights[h] for h in Y1|Y2|Y3)
        assert total==(count(B,X)+count(C,neg(X))-count(A,Z)
                       +2*len(B)*len(C)-len(A)**2)
        assert total<=(p-1)**2
        def ordered(S):
            return len(S)*(len(S)-1)
        left=2*(ordered(X)+ordered(B)+ordered(C)-ordered(A))-ordered(Z)
        assert left<=2*(len(H)-1)
        inv=neg(X)
        for u in X:
            E=excess(X,u,p)+excess(inv,minus(u,p),p)
            assert len(X)+2*max(len(B),len(C))<=2*p+1+E
        key=bool(Z)
        stats[key]+=1
        best[key]=max(best[key],len(T))
    def grow(T,sums,index):
        check(T)
        for i in range(index,len(pairs)):
            point=pairs[i]
            nxt=T+[point]
            extra={sum3(t,point) for t in nxt}-{zero}
            if sums.isdisjoint(extra):
                grow(nxt,sums|extra,i+1)
    stats=Counter()
    best=Counter()
    grow([],set(),0)
    return [(key,stats[key],best[key]) for key in (False,True)]


if __name__=='__main__':
    for p in (5,7,11,13,17,19):
        print('filas',p,*correlations(p))
    for p in (5,7,11,13):
        print('rectas',p,*affine(p))
    print('familias',5,exhaustive(5))
