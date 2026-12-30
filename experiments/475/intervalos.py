"""Run intervalos.cpp modulo coprime integers, recover coefficients, check gcd."""
from math import factorial,gcd,prod
from subprocess import check_output
import sys
assert __debug__
exe=sys.argv[1]
for n in range(int(sys.argv[2]),int(sys.argv[3])+1):
    k=min(4,n-1)
    bound=factorial(n)*prod(i**(n-i+1) for i in range(2,n))
    values=[0]*k
    modulus=1
    q=1<<56
    while modulus<=2*bound:
        while gcd(modulus,q)>1:q-=1
        lines=check_output([exe,str(n),str(k),str(q)],text=True).splitlines()
        assert len(lines)==k
        for j,line in enumerate(lines):
            a,b,r=map(int,line.split())
            assert a==n and b==j+1 and abs(r)<q
            t=((r-values[j])*pow(modulus,-1,q))%q
            values[j]+=modulus*t
            assert (values[j]-r)%q==0
        modulus*=q
    values=[c if c<=modulus//2 else c-modulus for c in values]
    assert max(map(abs,values))<=bound
    g=gcd(*values)
    print(n,*values,'gcd',g,flush=True)
    assert g>0
    while g%2==0:g//=2
    while g%3==0:g//=3
    assert g==1
