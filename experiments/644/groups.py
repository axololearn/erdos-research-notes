"""Check integral inequalities for predicados.md and trazas.md with Z3.
No steps involving matroids, cardinality selection or probability are automated.
"""
from z3 import Ints, Solver, If, unsat


def checked(name, conditions, assertions):
    solver = Solver()
    solver.add(*conditions)
    for index, value in enumerate(assertions):
        solver.push()
        solver.add(value == False)
        result = solver.check()
        if result != unsat:
            raise AssertionError((name,index,result,solver.model() if str(result)=="sat" else None))
        solver.pop()
    print(name,len(assertions),"checks passed")


def predicates():
    k,t,r,d,n,j,w,h,a,b,c,e,i,u,v,q,qq,p,pp = Ints("k t r d n j w h a b c e i u v q qq p pp")
    base = [r>=d,d>=0,3*k>=20*r+22,t==(3*k+6)/4,w==n-t,w==k+j,j>=0,h>=0,h<=r-d]
    checked("space",base,[
        k>=5*r+3,k>=4*r+5,k>=6*r,t>=5*r+7, n-3*r-3>w,
        n-3*r-3-(d+1)-(w+3)>=d, n-3*r-3-(w+1)>=d,
        k-h>d, n-3*r-(d+1)-(d+3)>=3*(2*d+1)])
    conditions = base+[
        a>=0,a<=h,b>=0,b<=h,c>=0,c<=h,e>=0,e<=h,
        a>=h-j,i>=0,i<=a,i<=b,u==a+b-i,v>=0,v<=b-i,u+v<=h,
        w-h+i<=q,q<=w-h+i+1,q%2==(a+b)%2,
        w-h+u+v<=qq,qq<=w-h+u+v+3,qq%4==0,
        p>=0,p<=d+1,pp>=0,pp<=d+3,
        k-c+p<=q,(k-c+p)%2==q%2,k-e+pp<=qq,(k-e+pp)%4==0]
    x,y,z,f=k-a,k-b,k-c+p,k-e+pp
    A,B,C,F=(x+z-y)/2-f/4,(y+z-x)/2-f/4,(x+y-z)/2-f/4,f/4
    checked("counts",conditions,[
        u-v>=h-j,A+C+2*F==x,B+C+2*F==y,A+B+2*F==z,4*F==f,
        A+B+C+4*F<=n-h,C>=0,A>=d,B>=d,F>=d,
        A+B-2*d>=p,4*F-4*d>=pp,4*F-4*d-pp-3*(r-d)>=3*(r-d)-h])
    assert 161**5<2**37
    for a in range(8):
        for b in range(8):
            assert any((j&a).bit_count()%2==0 and (j&b).bit_count()%2==0 for j in range(1,8))


def dense():
    k,q,m,z,a,b,c,rho,i=Ints("k q m z a b c rho i")
    base=[k>=1,q==(k+3)/4,z>=0,4*z<=3*k,m>=k+3*q-z,
          rho==k+3*q-m,a>=0,b>=0,c>=0,a<=2*q,i>=0,i<=a/2,
          a>=rho-If(z>2*q,z-2*q,0),b>=rho-(a+1)/2,c>=rho-i]
    M=m-4*q
    demand = [If(k-s>2*q,k-s-2*q,0) for s in [a,b,c]]
    checked("dense sections",base,[m>=4*q,a+b+c>=2*rho,sum(demand)<=2*M]+[x<=M for x in demand])


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Assertions required")
    predicates()
    dense()


def sharp():
    k,q,m,z,a,b,c,rho,i,u=Ints("k q m z a b c rho i u")
    for res in (1,2):
        K=4*u+res
        t=3*u+2
        count=4*u+3 if res==1 else 4*u+2
        floors=[2*u+1]*3 if res==1 else [2*u,2*u+1,2*u+1]
        rule=[u,u+1,u+1] if res==2 else [u,u,u]
        base=[u>=2,k==K,z>=0,4*z<=3*k,m>=k+t-z,rho==k+t-m,
              a>=0,b>=0,c>=0,a<=2*u+res-1,i>=0,i<=a/2,
              a>=rho-If(z>2*u+res-1,z-(2*u+res-1),0),b>=rho-(a+1)/2,c>=rho-i]
        M=m-count
        def positive(x):
            return If(x>0,x,0)
        demand = [positive(k-s-r) for s,r in zip([a,b,c],floors)]
        checked("sharp "+str(res),base,[m>=count,a+b+c>=2*rho,sum(demand)<=2*M]+
                [x<=M for x in demand]+[x>=rho-y for x,y in zip([a,b,c],rule)])
        for n in range(2,100):
            high=[n,n+1,n+1,n+1] if res==1 else [n+1,n,n+1,n]
            allowed = [sum(high[l-4] for l in range(4,8) if (l&row).bit_count()%2)
                       for row in range(8)]
            expected=[2*n+1]*3 if res==1 else [2*n,2*n+1,2*n+1]
            assert allowed[4]>=4*n+res
            assert [min(allowed[s],allowed[s+4]) for s in range(1,4)]==expected
    for k in range(9,500):
        u,r=divmod(k,4)
        n=k+3*u+[0,2,2,3][r]-1
        if r==1:
            assert 4*n-7*k==1 and 5*n<9*k and (k+1)%4!=0
        else:
            assert 4*n<7*k


if __name__=="__main__":
    sharp()
