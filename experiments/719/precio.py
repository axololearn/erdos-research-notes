"""Exact budget for the supporting function at k = 12288. Python >= 3.10."""
from fractions import Fraction as F
from math import comb, isqrt, log, ceil
from collections import Counter


k = 12288
q = 4919
N = 3000000000
p = F("1.24407")/k
w2, w3, w4 = F("2.641")/k**2, F("4.026")/k**3, F("3.396")/k**4


def check(statement):
    if not statement:
        raise ValueError("certificate failed")


def pow1(n, x, side):
    # (1-x)^n by Bonferroni. Odd degree below, even above.
    return sum(comb(n,j)*(-x)**j for j in range(24+side))


def marks():
    check(all(q % d for d in range(2, isqrt(q)+1)))
    r = k-1
    den = 10**18
    lo = hi = den
    for i in range(r):
        lo = lo*(N-i)//N
        hi = (hi*(N-i)+N-1)//N
    L = F(hi, den)*pow1(N-r, F(1,q**3), 1)
    def g(n, a, side=1):
        labels = [1,1,F(1,2),F(185,648),F(1,4),F(9,64),
                  F(9,64),F(1,64),F(1,128)]
        return sum(labels[d]*comb(n,d)*F(1,q**d)*pow1(n-d,F(1,q),side)
                   for d in range(a,9))
    check(pow1(N-r,F(1,q**3),0)>0 and g(r,0,0)>0)
    marginal = F(lo,den)*pow1(N-r,F(1,q**3),0)*g(r,0,0)/q*F(q-2,q-1)
    check(marginal >= p)
    Pk = F(hi,den)*F(N-r,N)
    V = pow1(N-k,F(2*q-1,q**4),1)
    def pair(i,j):
        return (Pk*V/q**2)*(g(r-1,i)*g(r-1,j)+F(r-1,q**2))
    check(L*g(r,0)/(q*N) + L*g(r,1)/(q*r) + pair(0,0) <= w2)
    check(3*pair(1,0)/(k-2) <= w3)
    check(3*pair(1,1)/((k-2)*(k-3)) <= w4)
    check(w2 >= F(4,3)*w3 and 2*w3 >= 3*w4)


def bound(d, y, exact):
    C = y*(y+2)
    if d <= y:
        return (2*y-d/2)/C
    if exact:
        # Round down before summing the series for log(d/y).
        a = F(((d-y)/(d+y)*10**9).__floor__(),10**9)
        lg = 2*sum(a**i/i for i in range(1,32,2))
    else:
        lg = log(d/y)
    return d/(d-1)**2*(lg+1/d-1/y+3*(y-1)**2/(2*C))


# Exponent of load, A, 1000*theta and supporting threshold y.
# With y = 0 apply the ordinary test.
PARAMS = [
    (-5,23,520,10),(-2,22,500,10),(0,21,480,11),
    (2,21,450,12),(4,21,420,14),(6,22,390,16),
    (7,23,360,17),(8,24,330,19),(9,25,300,20),
    (10,26,275,22),(11,27,235,23),(12,30,205,26),
    (13,30,170,27),(14,16,250,0),(15,18,200,0),
    (16,24,180,0),(18,30,145,0),(19,36,100,0),(21,48,75,0)]


def pairs(e,x):
    _,A,t0,y = max(row for row in PARAMS if row[0] <= e)
    theta = F(t0,1000)
    h,j,u = w2/(2*x),w3/(3*x),w4/(4*x)
    # Floating point proposes s. The three exact comparisons are decisive.
    sf = max(float(2*A*v*v/theta)**(1/i)
             for i,v in [(1,h),(3,j),(5,u)])
    s = F(ceil(sf*10**21)+10,10**21)
    check(0 < s < 1)
    check(2*A*h*h <= theta*s and 2*A*j*j <= theta*s**3
          and 2*A*u*u <= theta*s**5)
    B0 = 4*s*(4*p+k)
    W = 2/theta*(5184*h*h/s+216*h*j/s**2+27*j*j/s**3)
    R0 = 4*(1+3*s)*max(h,j/s,u/s**2)*(1+24*h/(s*theta))
    D0 = W+R0+12*(k+4)*h+36*j/s+336*h+288*h*j/(theta*s)
    D1 = p*(9+72*k*h/theta)
    z = 1-theta/4-16*k*h
    C1,C2 = 16*s*(k+1)*h,8*s+8*h*B0/theta
    data = D0,D1,z,B0,C1,C2,14*s*k*p,R0
    approx = tuple(map(float,data))
    def violates(Y,exact):
        d0,d1,base,b0,c1,c2,r,r0 = data if exact else approx
        z0 = base-(2*p if exact else float(2*p))/Y
        if A*z0 <= 1:
            return False
        E = d0+d1/Y
        d = A*(b0/Y+E)
        if not y:
            return A*z0 > 1+d
        C0 = c1+c2/Y
        H = (3*(2*r/Y + E + r0)/2
             + A*C0*(b0/(3*Y) + E + r/Y))
        f = bound(d,F(y) if exact else y,exact)
        return A*z0*(f - A*H/(2*y*(y+2))) > 1

    # Floating search for a candidate, followed by the actual test.
    lo,hi = 0.,1.
    for _ in range(42):
        mid = (lo+hi)/2
        if violates(mid,False):
            hi = mid
        else:
            lo = mid
    Y = F(ceil(hi*1000004*10**7),10**13)
    check(violates(Y,True))
    return Y


def indiv(s):
    return max(w2/s,w3/s**2,w4/s**3)+12*w2/s+4*k*w2


def single(x):
    # Find a low-cost certificate for (6), then verify its exact inequality.
    scale = float(w4/x)**(1/3)
    def score(t):
        g = max(float(w2)/t,float(w3)/t**2,float(w4)/t**3)
        a = (g+12*float(w2)/t+4*k*float(w2))/float(x)
        return (float(4*p)+k*t)/(1-a) if a < 1 else 1.
    sf = min((scale*1.06**i for i in range(1,100)), key=score)
    s = F(ceil(sf*10**21),10**21)
    Y = F(ceil(score(float(s))*10**13 + 5),10**13)
    check(0 < s < 1 and Y > 0)
    check(indiv(s)/x+(4*p+k*s)/Y < 1)
    return Y


def budget(grid=64):
    X = 2**72
    s = F(6,10**13)
    cap = F(1,6)
    external = 22000000
    check(indiv(s)/X + 4*cap + k*s*external < 1)
    check(1000*w2 < X*cap)
    start = F(1000,999)*(4*p/cap + F(k,external))
    best = None
    total = F(1,32)
    costs = Counter()
    for e in range(-5,72):
        for i in range(grid,2*grid):
            x = F(2)**e*i/grid
            quote = pairs(e,x) if e<22 else single(x)
            best = quote if best is None else min(best,quote)
            cost = min(x/i,best*(F(1,i)+F(1,i+1))/2)
            total += cost
            costs[0 if e < 14 else 1 if e < 22 else 2] += cost
    net = (k-6)*p-start-total
    print("k, grid, intervals", k,grid,77*grid)
    print("approximations: pair test, plain, individual, truncation")
    print(*(float(costs[i]) for i in range(3)),float(start))
    print("net", float(net))
    check(net > F("1.0044853"))
    check(start < F("0.002992"))
    check(best < 1)
    for i,top in enumerate(["0.178608", "0.008722", "0.017407"]):
        check(costs[i] < F(top))


if __name__=="__main__":
    marks()
    budget()
