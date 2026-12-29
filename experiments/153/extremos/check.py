"""Integer verification of the endpoint correction to Erdős 153."""
from bisect import bisect_right
from local import D, W, ab, cd, partition, data, extra, certify, choices, strips, problem, grid, Path
from check_30584 import transitions

if not __debug__:
    raise RuntimeError("Run without -O or -OO")

def verify_local():
    transitions()
    A=choices()
    assert set(A)==set(range(5,65)) and min(A.values())>=0
    assert [A[k] for k in (5,6,7)]==[1,4,3]
    for k in range(5,8):
        assert certify(k,A)
    for k in range(8,65):
        w=[(W[j-1] if j<=6 else 0) + sum(A[m]*max(m-j,0) for m in range(5,k+1))
           for j in range(1,k)]
        assert min(w)>=0
        for g in range(1,k):
            assert sum(w[g-1:])<=5*(k-g)*(k-g+1)
    # No new pairs for k>64. For g<64 the slack increases with k.
    print("Endpoint charges verified.")

def verify():
    M,jumps,R=problem()
    A=choices()
    original,old_jumps=data()
    assert jumps==old_jumps and original==5290024888916228480 and D==10**16
    rows=dict((k,r) for r,k in partition()[1])
    assert set(range(4,65))<=set(rows)
    assert R==[(rows[m],rows[m]-2*(rows[m]*80//200),m,A[m]) for m in range(5,65) if A[m]]
    assert M==original-4*sum(s*a for r,s,m,a in R)
    for r,s,m,a in R:
        assert 0<s<r<D//2 and (r+s)%2==0
        assert m*a<=ab(m)[1]-ab(m-1)[1]
    X=grid(R)
    n=len(X)-1
    v=list(map(int,Path(__file__).with_name('test.txt').read_text().split()))
    assert len(v)==n and min(v)>0 and X[0]==0 and X[-1]==D//2
    X.extend([D-x for x in X[-2::-1]])
    v.extend(v[::-1])
    F,J=[0],[0]
    for a,b,t in zip(X,X[1:],v):
        assert b>a
        F.append(F[-1]+(b-a)*t)
        J.append(J[-1]+(b-a)*(F[-2]+F[-1]))
    def primitive(z):
        if z<=0: return 0,0
        assert z<D
        i=bisect_right(X,z)-1
        y=z-X[i]
        f=F[i]+y*v[i]
        return f,J[i]+y*(F[i]+f)
    base=1000*(2*104-130)+306720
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
    for r,s,m,a in R:
        assert all(b in X for b in (s,(r-s)//2,(r+s)//2))
        # Twice integral over the cell of F(theta(x)), theta of slope +/-1 or 0.
        def sweep(l,u,h):
            fl,jl=primitive(l)
            fu,ju=primitive(u)
            if l==u: return 2*h*fl,0
            assert abs(l-u)==h
            return abs(ju-jl),abs(fu-fl)
        for i in range(bisect_right(X,(r+s)//2)-1):
            l,u=X[i],X[i+1]
            y,z=sweep(max(0,l-s),max(0,u-s),u-l)
            e,f=sweep(min(r-l,l+s),min(r-u,u+s),u-l)
            assert e>=y
            U[i]-=1000*m*a*(e-y)
            O[i]+=1000*m*a*(z+f)
    # Means of f no larger than lambda/10^4 times v.
    lam=max((u+2*(b-a)*1000*D*t//10000-1)//(2*(b-a)*1000*D*t//10000)
            for a,b,u,t in zip(X,X[1:],U,v))
    cumulative=0
    for i in range(n):
        h=X[i+1]-X[i]
        assert U[i]>0 and O[i]>=0
        assert 10000*U[i] <= lam*(2*h*1000*D*v[i])
        if i==0:
            assert 700000*(2*h*O[i]) <= U[i]
        else:
            assert 700000*h*O[i] <= 2*cumulative
        cumulative+=U[i]
    print(n,'cells per half,',len(R),'strips per end.')
    print('M =',M,'/',D,'lambda =',lam,'/ 10000')
    assert lam*700003*D < M*10000*700000
    print('Certified lower bound 30.672 for the limit inferior.')

if __name__=='__main__':
    verify_local()
    verify()
