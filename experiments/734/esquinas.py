"""Inercia exacta en dos ejes de la familia mixta. Sólo Python estándar."""
from math import isqrt
from dos_opciones import multiply


def grid(poly):
    q = 1 << (poly.bit_length()-1)
    mult = [[multiply(i,j,poly) for j in range(q)] for i in range(q)]
    assert all(len(set(row))==q for row in mult[1:])
    sq = [mult[i][i] for i in range(q)]

    def blocks():
        for i in range(q):
            yield [(i,j) for j in range(q)]
        for t in range(q):
            if not t or (t&1):
                for c in range(q):
                    yield [(i,mult[t][i]^c) for i in range(q)]
            if t:
                for c in range(q):
                    for s in (0,1):
                        yield [(i,mult[t][sq[i]]^c) for i in range(q) if (mult[t][i]&1)==s]

    cells={}
    for L in blocks():
        # Ejes y=0 e y=x, se quita el origen.
        a=[x-1 for x,y in L if x and y==0]
        b=[x-1 for x,y in L if x and y==x]
        if not a or not b:
            continue
        assert len(a)==len(b)==1 and (a[0],b[0]) not in cells
        ext=[x*q+y for x,y in L if y and x!=y]
        assert len(ext)==len(L)-2
        cells[a[0],b[0]]=ext
    assert len(cells)==(q-1)**2
    return q,cells


def compression(q,cells,weighted):
    # Cada punto exterior selecciona un emparejamiento parcial entre ejes.
    t=q-1
    hits=[0]*(q*q)
    rows=[[0]*t for _ in range(2)]
    cols=[[0]*t for _ in range(2)]
    W={(i,j):q//(2+len(ext)) if weighted else 1 for (i,j),ext in cells.items()}
    for (i,j),ext in cells.items():
        w=W[i,j]
        assert w in (1,2)
        mask=sum(1<<x for x in ext)
        assert not ((rows[0][i] | cols[0][j]) & mask)
        for u in range(w):
            rows[u][i]|=mask
            cols[u][j]|=mask
        for x in ext:
            hits[x]+=w
    def same(U,i,k):
        if i==k:
            return 0
        return sum((A[i]&B[k]).bit_count() for A in U for B in U)
    R=[[same(rows,i,k) for k in range(t)] for i in range(t)]
    C=[[same(cols,i,k) for k in range(t)] for i in range(t)]
    X=[[W[i,j]*sum(hits[x]-W[i,j] for x in cells[i,j]) for j in range(t)] for i in range(t)]
    if q<=16:
        S={e:set(v) for e,v in cells.items()}
        # Contraste directo de las tres compresiones.
        RR=[[0]*t for _ in range(t)]
        CC=[[0]*t for _ in range(t)]
        XX=[[0]*t for _ in range(t)]
        for i,j in cells:
            for k,l in cells:
                if i!=k and j!=l:
                    value=W[i,l]*W[k,j]*len(S[i,l]&S[k,j])
                    RR[i][k]+=value
                    CC[j][l]+=value
                    XX[i][l]+=value
        assert (R,C,X)==(RR,CC,XX)
    def entry(M,i,j):
        return M[i][j]-M[-1][j]-M[i][-1]+M[-1][-1]
    return [[entry(R if i<t-1 else C,i%(t-1),j%(t-1))
             if i//(t-1)==j//(t-1) else entry(X,min(i,j),max(i,j)-(t-1))
             for j in range(2*t-2)] for i in range(2*t-2)]


def inertia(q,H,shift):
    # Base de diferencias contra el último vector, separada por eje.
    # 257>q garantiza que el desplazamiento no sea raíz racional de
    # ningún menor principal del haz, cuyo coeficiente líder es primo a 257.
    n=len(H)
    A=[[257*H[i][j]+(257*shift+1)*(q-1)*(1+(i==j))*(i//(q-2)==j//(q-2))
        for j in range(n)] for i in range(n)]
    last=1
    negatives=0
    for k in range(n):
        d=A[k][k]
        assert d
        negatives+=(d<0)!=(last<0)
        for i in range(k+1,n):
            for j in range(i,n):
                a,b=divmod(d*A[i][j]-A[k][i]*A[k][j],last)
                assert not b
                A[i][j]=a
        last=d
    return negatives


if __name__=='__main__':
    print("q peso dimension umbral_entero negativos_a_1/257 negativos_al_umbral_mas_1/257")
    for poly in (0b111,0b1011,0b10011,0b100101,0b1000011):
        q,cells=grid(poly)
        for weighted in (False,True):
            H=compression(q,cells,weighted)
            shift=isqrt(q**3)//4
            print(q,1+int(weighted),len(H),shift,inertia(q,H,0),inertia(q,H,shift),flush=True)
