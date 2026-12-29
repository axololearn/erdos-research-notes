"""Exact integer Bernstein subdivision for the two-layer inequalities."""
from itertools import product
from math import comb, lcm

class P(dict):
    def __add__(self,g):
        h=P(self)
        for t,c in poly(g).items(): h[t]=h.get(t,0)+c
        return h
    __radd__=__add__
    def __neg__(self):
        return P((t,-v) for t,v in self.items())
    def __sub__(self,g):
        return self+(-g)
    def __rsub__(self,g):
        return g+(-self)
    def __mul__(self,g):
        h=P()
        for t,c in self.items():
            for u,b in poly(g).items():
                key=tuple(i+j for i,j in zip(t,u))
                h[key]=h.get(key,0)+c*b
        return h
    __rmul__=__mul__
    def __pow__(self,n):
        return 1 if not n else self*self**(n-1)

def poly(g):
    return g if isinstance(g,P) else P({(0,0,0,0):g})

# Coefficients over the unit cube. P, D, X, K stand for 2p, d/3, x, 100k-2331.
p,d,x,k=(P({tuple(int(i==j) for j in range(4)):1}) for i in range(4))
# Write all expressions in their natural variables first.
s=1-2*p
r=p*x
U=s+r
V=(1-p+d)**2
Z=V-k*s*p*d
W=k*p*d-V
T=2*d-1+x
A=Z*(1+5*T)+k*p**2*(T*T-2*d*x)
expressions=[Z-p**2,A,A*U+2*r*V,2*p*V-W*U,A*(W*U-p*V)+r*V*W]

def convert(g):
    n=tuple(max(t[j] for t,c in g.items() if c) for j in range(4))
    B={}
    for (a,b,c,m),v in g.items():
        if not v:continue
        for i in range(m+1):
            key=(a,b,c,i)
            B[key]=B.get(key,0)+v*2**(n[0]-a)*3**b*100**(n[3]-m)*comb(m,i)*2331**(m-i)
    # Coefficients times positive common factors.
    M=lcm(*(comb(q,j) for q in n for j in range(q+1)))
    L=[]
    for t in product(*(range(i+1) for i in n)):
        h=0
        for u,v in B.items():
            for a,b,c in zip(t,u,n):
                if a<b:break
                v*=comb(a,b)*(M//comb(c,b))
            else:h+=v
        L.append(h)
    return n,L

def split(n,B,j):
    m=n[j]
    if m==0:return (n,B),(n,B)
    s=1
    for a in n[j+1:]:s*=a+1
    L=[0]*len(B)
    R=[0]*len(B)
    for a in range(0,len(B),s*(m+1)):
        for b in range(a,a+s):
            u=B[b:b+s*(m+1):s]
            for i in range(m+1):
                L[b+i*s]=u[0]<<(m-i)
                R[b+(m-i)*s]=u[-1]<<(m-i)
                u=[x+y for x,y in zip(u,u[1:])]
    return (n,L),(n,R)

def ok(U):
    return min(U[1])>=0

def prove(g,path=''):
    D,A,L,R,J=g
    if ok(D) or ok(A) or (ok(L) and (ok(R) or ok(J))):
        return 1,len(path)
    if len(path)>65:raise ValueError(path)
    j=(0,1,1,0,2)[len(path)%5]
    left,right=zip(*(split(n,B,j) for n,B in g))
    a,m=prove(left,path+'0')
    b,n=prove(right,path+'1')
    return a+b,max(m,n)

if __name__=='__main__':
    print(prove(list(map(convert,expressions))))
