"""Exact tail for 2k individual upper bounds (no independence assumed)."""
from math import comb
from fractions import Fraction
import sys

def tail(k,p=45,q=20):
    K=k//2
    L=K//2
    d=(p*k+99)//100
    t=(q*k+99)//100
    n=K-L
    D=K+1-d
    total=comb(d+t-1,n)
    fail=sum(comb(t,i)*comb(d-1,n-i) for i in range(min(D,n+1)))
    return Fraction(2*k*fail,total)

if __name__=='__main__':
    p,q,limit = (map(int,sys.argv[1:]) if len(sys.argv)>1 else (45,20,2000))
    bad=[]
    for k in range(18,limit+1):
        val=tail(k,p,q)
        if val>=1: bad.append(k)
    start=bad[-1]+1 if bad else 18
    print("last",bad[-1:] or None,"first",start)
    if start<=limit:
        val,k=max((tail(k,p,q),k) for k in range(start,limit+1))
        print("max",k,str(val),float(val))
