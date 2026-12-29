from fractions import Fraction as F
from math import comb,lcm,prod
from itertools import product
deg=(6,5,3,2)
pts=list(product(*(range(d+1) for d in deg)))
def basis(d):
    M=[[F(comb(d,j)*i**j*(d-i)**(d-j),d**d) for j in range(d+1)]+[F(i==j) for j in range(d+1)] for i in range(d+1)]
    for i in range(d+1):
        M[i]=[x/M[i][i] for x in M[i]]
        for j in range(d+1):
            if i!=j: M[j]=[a-M[j][i]*b for a,b in zip(M[j],M[i])]
    return [row[d+1:] for row in M]
B=[basis(d) for d in deg]
def values(p,d,x,k):
    q=1-p; r=x*p; U=1-2*p+r
    V=(q+d)**2; Z=V-k*(1-2*p)*p*d; W=k*p*d-V
    h=p-r; a=2*p*d
    A=Z+k*(a-h)**2+5*Z*(a-h)/p-k*a*r if p else Z*(5*(2*d+x)-4)
    return Z-p*p,A,A*U+2*r*V,2*p*V-W*U,A*(W*U-p*V)+r*V*W
def checks(box):
    grid=[[a+(b-a)*j/d for j in range(d+1)] for (a,b),d in zip(box,deg)]
    arr=[values(*v) for v in product(*grid)]
    def ok(i):
        a=[(row[i],) for row in arr]
        for j,d in enumerate(deg):
            block=prod(e+1 for e in deg[j+1:])
            out=[None]*len(a)
            for ix,r in enumerate(a):
                offset=ix//block%(d+1)
                w=B[j][offset]
                out[ix]=(sum(a[ix+(l-offset)*block][0]*b for l,b in enumerate(w)),)
            a=out
        return min(a)[0]>=0
    return ok(0) or ok(1) or (ok(2) and (ok(3) or ok(4)))
def run(box,level):
    if checks(box):return 1,level
    j=(0,1,1,0,2)[level%5]
    l,r=box[j];m=(l+r)/2
    a,b=run(box[:j]+[(l,m)]+box[j+1:],level+1)
    c,d=run(box[:j]+[(m,r)]+box[j+1:],level+1)
    return a+c,max(b,d)
print(run([(F(0),F(1,2)),(F(0),F(3)),(F(0),F(1)),(F(2331,100),F(2332,100))],0))
