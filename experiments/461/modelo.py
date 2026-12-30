"""Exact finite checks for the inverse kernel.

The example uses a rational approximation to geometric tails for each prime.
No numerical approximation is used for the signs or probabilities below.
The infinite theorem is proved separately in notes/461/modelo.md.
"""
from fractions import Fraction as F
from math import isqrt
from functools import lru_cache


def run(n, b, theta):
    # floor(10^6 * p^(-(b-1)/b)) by bisection with integer powers
    def tail(p):
        q = 10**6
        low, high = 0, q
        while low+1 < high:
            mid = (low+high)//2
            if mid**b * p**(b-1) <= q**b:
                low = mid
            else:
                high = mid
        return F(low,q)

    factor = list(range(n+1))
    for p in range(2,isqrt(n)+1):
        if factor[p]==p:
            for j in range(p*p,n+1,p):
                factor[j]=p
    mu, prob = [0,1],[F(0),F(1)]
    tail = lru_cache(None)(tail)
    for m in range(2,n+1):
        p = factor[m]
        mu.append(0 if m%(p*p)==0 else -mu[m//p])
        prob.append(prob[m//p]*tail(p))
    residual = [F(0)]+[F(1,d)-theta*prob[d] for d in range(1,n+1)]
    weights = [F(0)]+[sum(mu[k]*residual[k*m] for k in range(1,n//m+1))
                      for m in range(1,n+1)]
    assert all(w>0 for w in weights[1:])
    for d in range(1,n+1):
        assert sum(weights[d::d],theta*prob[d]) == F(1,d)
    assert theta+sum(weights)==1
    print(n, b, theta, min(weights[1:]), sum(1 for w in weights if w>0))


if __name__ == '__main__':
    for args in [(64,4,F(3,10)), (256,4,F(21,100)), (1024,5,F(22,100)),
                 (4096,6,F(9,40))]:
        run(*args)
