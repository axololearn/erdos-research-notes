"""Exact upper bounds for the two hypergeometric tails, k < 50000."""
from math import comb,prod

class Binomial:
    def __init__(self):
        self.previous=None
    def __call__(self,n,j):
        assert 0<=j<=n
        if self.previous is None:
            c=comb(n,j)
        else:
            m,i,x=self.previous
            def ratio(a,b): # numerator of a!/b! when a>=b, else one
                return prod(range(b+1,a+1))
            numer=x*ratio(n,m)*ratio(i,j)*ratio(m-i,n-j)
            denom=ratio(m,n)*ratio(j,i)*ratio(n-j,m-i)
            c,rest=divmod(numer,denom)
            assert rest==0
        self.previous=n,j,c
        return c

class Tail:
    def __init__(self):
        self.A,self.B,self.C=Binomial(),Binomial(),Binomial()
    def __call__(self,x,y,n,j):
        # Number of successes among n draws from x successes and y failures.
        assert 0<=j<=min(x,n) and n-j<=y
        a=j*(y-n+j)
        b=(x-j+1)*(n-j+1)
        assert 0<=a<b
        return (b*self.A(x,j)*self.B(y,n-j),(b-a)*self.C(x+y,n))

def main():
    first=Tail()
    second=Tail()
    maximum=(-1,-1)
    count=0
    for k in range(3,50000):
        D=127*k//500
        # Need k-3D+6 <= s <= ell <= D-2.
        if 4*D<k+8: continue
        count+=1
        z=k-3*D+8
        t=(9*k+99)//100
        assert z>=t
        bad=z*D//(z-t+1)
        R=207*k//1000
        x,y=first(k-D-1-bad,bad,k-2*D+3,R-1)
        u,v=second(t,k-z,R,4*D-k-7)
        a,b=k*(x*v+y*u),y*v
        assert 2*a < b
        maximum=max(maximum,(10**6*a//b,k))
    print(count,maximum)
if __name__=='__main__':
    main()
