"""Nullity of the off-parity bilinear system in notes/677/reciprocidad.md."""
from math import isqrt
def primes(k):return [p for p in range(2,k+1) if all(p%q for q in range(2,isqrt(p)+1))]
def val(n,p):
    if p==-1:return int(n<0)
    s=0
    while n%p==0: s+=1;n//=p
    return s
def augment(base,V):
    h=dict(base)
    for z in V:
        while z:
            j=z.bit_length()
            if j not in h:
                h[j]=z
                break
            z^=h[j]
    return h

def opp(k):
    rows=[(i,j) for i in range(1,k) for j in range(1,k) if (i-j)%2]
    r={ij:1<<index for index,ij in enumerate(rows)}
    sub={}
    for p in primes(k):
        def bidx(i):
            return [j for j in range(1,k) if ((i+j)%2 and
                (val(abs(i-j),p)+val(i if j<i else k-i,p))%2)]
        R={i:bidx(i) for i in range(1,k)}
        equations=[sum(r[x,j] for x in R[i])^sum(r[i,y] for y in R[j]) for i in R for j in R if (i-j)%2==0]
        sub=augment(sub,equations)
    return len(r)-len(sub)

def check(k):
    # Recompute the operators on the full point basis, then on adjacent pairs.
    for p in [-1]+primes(k):
        K=[[0 if i==h else val(h-i,p)%2 for h in range(k)] for i in range(k)]
        for i in range(k):
            K[i][i]=sum(K[i])%2
        for i in range(1,k):
            running=0
            for j in range(1,k):
                running^=K[i-1][j-1]^K[i][j-1]
                if p==-1: assert running==(i%2 if i==j else 0)
                elif (i-j)%2:
                    assert running==(val(abs(i-j),p)+val(i if j<i else k-i,p))%2
    return opp(k)

if __name__=="__main__":
    values=[check(k) for k in range(6,65)]
    print("k=6..64",values)
    assert values==[1+int(k%2==0) for k in range(6,65)]
