"""Rational checks for the two branches in the proof of 94.2."""
from fractions import Fraction as F
from math import isqrt

K = F(471, 20)
scale = 10**10

def root_upper(x):
    assert x >= 0
    return F(isqrt(x.numerator*scale**2//x.denominator)+1,scale)

def check(p, P, d, D):
    # Upper-case letters denote right endpoints. Scalars named q, a below
    # are lower endpoints. U bounds the excess (u-a) from above.
    q, Q = 1-P, 1-p
    x0 = (K+4)/(4*K)
    x = min(P,max(p,x0))
    M = K*x*(1-2*x)-4*(1-x)
    if M <= 0: return True
    delta = (D*M-max(0,d-Q,q-D)**2)/K
    if delta <= 0: return True
    a,A = 2*p*d,2*P*D
    U = delta/p
    m = a+U-root_upper(U*(2*a+U))
    B = max(Q*(1-8/K), Q*(1-4/K)-d/2+(20*A+200*U)/38)
    slope = 2*P-a-2*(q+d)**2/(K*Q)
    if not (m>P and (a-P)**2>2*delta+max(0,slope)**2/4 and
            2*a>1-m-p and (Q-m)**2 < 4*(q+d)**2/K and
            B<F(1,2)): return False
    R=1-m-B
    G=U*B+max(0,R)**2/4-a*(F(1,2)-B)
    if G < 0: return True
    if R<=0:return False
    H=root_upper(G)
    alpha=R/2+H
    gap=a-(1-B)/2-H
    if gap<=0 or a-(1-m-p)/2<=H:return False
    ell=G/gap
    bmin=B-G/(a-(1-m-p)/2)
    if bmin<=P+ell:return False
    V=R/2-H
    t=p-alpha-ell
    M=max(0,slope+2*U)
    return V>0 and 2*t>M and V*((a-P)**2+t*(t-M)) > U*A

def split(p,P,d,D,depth=0):
    if check(p,P,d,D): return (1,depth)
    if depth>=60: raise ValueError((p,P,d,D))
    if depth%2:
        x=(p+P)/2
        left,right=(p,x,d,D),(x,P,d,D)
    else:
        x=(d+D)/2
        left,right=(p,P,d,x),(p,P,x,D)
    u,h=split(*left,depth+1)
    v,k=split(*right,depth+1)
    return u+v,max(h,k)

def branch_one():
    # Same Bernstein subdivision as certifica.py, coefficient 7 instead of 5.
    from certifica import p,d,x,k,Z,T,r,U,W,V,prove,convert
    A=Z*(1+7*T)+k*p**2*(T*T-2*d*x)
    expressions=[Z-p**2,A,A*U+2*r*V,2*p*V-W*U,A*(W*U-p*V)+r*V*W]
    # The template uses k=(2331+K)/100, add 24/100.
    def shift(expr):
        from certifica import P
        return sum(P({(a,b,c,0):v})*(100*k+24)**j*100**(2-j)
                   for (a,b,c,j),v in expr.items())
    assert all(t[3]<=2 for expr in expressions for t in expr)
    return prove([convert(shift(f)) for f in expressions])

if __name__ == '__main__':
    print(branch_one())
    print(split(F(26,100), F(32,100), F(1,2), F(1)))
