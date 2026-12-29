"""Control exacto de las identidades finitas y de las integrales de energia.md."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations_with_replacement
from pathlib import Path

if not __debug__:
    raise RuntimeError('Hacen falta aserciones activas')


def convolve(a,b):
    out=defaultdict(int)
    for u,x in a.items():
        for v,y in b.items():
            out[u+v]+=x*y
    return dict(out)


def reverse(a):
    return {-u:x for u,x in a.items()}


def product(a,b,where=None):
    return sum(x*b.get(u,0) for u,x in a.items() if where is None or u in where)


def verify(B,M):
    # El argumento se duplica para no introducir coordenadas semienteras.
    k=len(B)
    J=range(2-max(B)%2,2*M+1,2)
    assert len(J)==M and B.issubset(J)
    indicator={j:1 for j in B}
    pairs=convolve(indicator,indicator)
    triples=convolve(pairs,indicator)
    mixed=convolve(pairs,reverse(indicator))
    for b in B:
        assert triples.get(b,0)==triples.get(-b,0)==mixed.get(-b,0)==0
        assert mixed[b]==2*k-1
    # Enteros con el factor común M, que se cancela en las desigualdades.
    f={j:M*(j in B)-k for j in J}
    g=convolve(f,f)
    A=convolve(g,f)
    D=convolve(g,reverse(f))
    R=reverse(D)
    e=product(A,A)
    assert e==product(D,D)==product(R,R)
    assert product(A,D)==product(D,R)
    support=B|{-b for b in B}
    a=product(A,A,support)
    d=product(D,D,support)
    z=abs(product(A,D,support)-product(D,R,support))
    assert max(a,d)<=e
    assert max(0,z-(e-d))**2<=(e-a)*(e-d)


def integral(a,b):
    return sum(F(x*y,i+j+1) for i,x in enumerate(a) for j,y in enumerate(b))


def main():
    x2=[0,0,1]
    y2=[1,-2,1]
    d=[F(3,2),-1,1]
    a=integral(x2,x2)/4
    b=integral(d,d)+integral(y2,y2)/4
    z=integral(d,y2)-integral(d,x2)/2
    assert (a,b,z)==(F(1,20),F(11,6),F(9,40))
    gain=z*z/(b-a+2*z)
    assert gain==F(243,10720)
    print('proyección',b,'ganancia',gain,'total',b+gain)
    count=0
    for M in range(1,11):
        for parity in (0,1):
            for mask in range(1,1<<M):
                B={2*(i+1)-parity for i in range(M) if mask>>i&1}
                sums=[x+y for x,y in combinations_with_replacement(B,2)]
                if len(set(sums))<len(sums) or any(x+s in B for x in B for s in sums):
                    continue
                verify(B,M)
                count+=1
    print('familias',count)
    n=0
    for line in Path(__file__).with_name('tramos.txt').read_text().splitlines():
        row=line.split()
        if len(row)<7:
            continue
        diameter,gap=map(int,row[4:6])
        B={gap+2*int(j) for j in row[6].strip(',').split(',')}
        verify(B,(diameter+1)//2)
        n+=1
    print('testigos de tramos',n)


if __name__=='__main__':
    main()
