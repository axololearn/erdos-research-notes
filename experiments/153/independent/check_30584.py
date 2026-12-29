"""Exact certificate for Q >= 30.5841 in the limit inferior of Erdős 153.
This code checks fixed data. It performs no network access and no floating-point operations.
The six interactions and lines are from mrm-vdb/sidon-gap-bounds, proof.md.
"""
from bisect import bisect_right
from pathlib import Path
from partition import D,ab,cd,data

if not __debug__:
    raise RuntimeError('Assertions must be enabled')

def transitions():
    weights = (40,26,8,-4,-6,-2)
    def charge(history):
        return sum(w for i,w in enumerate(weights) if (history >> i)&1)
    def certify(edges):
        # Any successful potential suffices, independently of how it was found.
        pot = [0]*64
        for _ in range(64):
            for x,y,w in edges:
                pot[y] = min(pot[y],pot[x]+w)
        assert all(w >= pot[y]-pot[x] for x,y,w in edges)
    for c,d in cd:
        certify([(x,(2*x+bit)%64,bit*(charge(x)-c)+d)
                 for x in range(64) for bit in (0,1)])
    for k in range(4,8):
        a,b=ab(k)
        assert a<=75
        certify([(x,((x<<g)+1)%64,5*g*g-charge(x<<(g-1))-a*g+b)
                 for x in range(1,64,2) for g in range(1,10)])
    for x in range(1,64,2):
        for g in range(1,7):
            assert 5*(g-7)*(g-8) >= charge(x<<(g-1))
    print('Local inequalities checked for the 12 systems.')

def certify_operator():
    mass,jumps=data()
    assert mass==5290024888916228480 and D==10**16 and len(jumps)==888
    # A symmetric mesh with step values on the first half supplied in a text file.
    X=[0]
    while X[-1]<D//2:
        X.append(min(D//2,X[-1]+max(1,X[-1]//300)))
    n=len(X)-1
    v=list(map(int,Path(__file__).with_name('test_values.txt').read_text().split()))
    assert n==len(v)==9621 and min(v)>0
    X.extend([D-x for x in X[-2::-1]])
    v.extend(v[::-1])
    assert len(v)+1==len(X) and X[-1]==D
    # F is the integral of v. J is twice the integral of F.
    F,J=[0],[0]
    for a,b,t in zip(X,X[1:],v):
        F.append(F[-1]+(b-a)*t)
        J.append(J[-1]+(b-a)*(F[-2]+F[-1]))
    def primitive(z):
        if z<=0:return 0,0
        assert z<D
        i=bisect_right(X,z)-1
        y=z-X[i]
        f=F[i]+y*v[i]
        return f,J[i]+y*(F[i]+f)
    # Multiply the kernel by 1000. At x+y=1 it is 2*104-130+10*30.5841.
    base=1000*(2*104-130)+305841
    U=[2*base*F[-1]*(X[i+1]-X[i]) for i in range(n)]
    O=[0]*n
    for r,w in jumps:
        assert 0<r<D and w>0
        f,j=primitive(r)
        for i in range(min(n,bisect_right(X,r))):
            a,b=primitive(r-X[i+1])
            U[i]+=1000*w*(j-b)
            O[i]+=1000*w*(f-a)
            f,j=a,b
        f=j=0
        for i in range(bisect_right(X,D-r)-1,n):
            a,b=primitive(X[i+1]+r-D)
            U[i]+=1000*w*(b-j)
            O[i]+=1000*w*(a-f)
            f,j=a,b
    # Cell means at most 529.0016 v. Primitive error at most 1/700000.
    cumulative=0
    for i in range(n):
        h=X[i+1]-X[i]
        assert h>0 and U[i]>0 and O[i]>=0
        assert 10000*U[i] <= 5290016*(2*h*1000*D*v[i])
        if i==0:
            assert 700000*(2*h*O[i]) <= U[i]
        else:
            assert 700000*h*O[i] <= 2*cumulative
        cumulative+=U[i]
    assert 5290016*700001*D < mass*10000*700000
    assert len(set(r for r,w in jumps)) == 885
    print(n,'cells per half,',len(jumps),'positive terms at 885 radii.')
    print('M =',mass,'/',D)
    print('Certified lower bound 30.5841 for the limit inferior.')

if __name__=='__main__':
    transitions()
    certify_operator()
