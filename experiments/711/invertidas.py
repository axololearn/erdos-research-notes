"""Colisiones al invertir los bits del parámetro q."""
from collections import Counter
from math import gcd

if not __debug__:
    raise RuntimeError("Se necesitan las aserciones")


def reverse(d):
    v=[0]
    for j in range(d):
        v=[2*x for x in v]+[2*x+1 for x in v]
    return v


def test(d,scale,k):
    n=2**d
    starts=[scale*b for b in reverse(d)]
    assert all(starts[starts[j]//scale]==scale*j for j in range(n))
    report={}
    for i in range(1,k+1):
        hits=Counter(b+i*q for q,b in enumerate(starts))
        size=len(hits)
        mult=max(hits.values())
        if scale==1 and i%2 and i>=2:
            m=i.bit_length()-1
            assert mult<=2**((d+2*m-1)//(2*m))
        if i%scale==0:
            a=i//scale
            if a & (a-1)==0:
                t=a.bit_length()-1
                if t<d:
                    assert size<=2**(t+(d-t)%2)*3**((d-t)//2)
        report[i]=(size,mult)
    reduced=[i for i in report if gcd(i,scale)==1 and i%2]
    print(d,scale,n,len(reduced),sum(report[i][0] for i in reduced),min(report[i][0] for i in reduced),max(report[i][1] for i in reduced))
    if scale==1:
        print([(i,report[i]) for i in (1,2,3,8,17,31) if i in report])


if __name__=='__main__':
    for d in (8,12,16):
        for scale in (1,13,31):
            test(d,scale,32)
