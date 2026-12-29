from status import *
from itertools import product
def relax(V):
    while True:
        D=set(a for v in V for a in v.labels())
        K={a:[b for b in D if match(a,b)] for a in D}
        T=[]
        for v in V:
            L=v.labels()
            if any(not K[z] for z in L):continue
            lo=[max(z[3],min(incoming_min(z,b) for b in K[z])) for z in L]
            if star(v.a,weights=lo)>7:continue
            v.lo=lo
            v.hi=upper(v.a,lo)
            T.append(v)
        if len(T)==len(V) and set(a for v in T for a in v.labels())==D:
            return T
        V=T

def square(d,c):
    return max(40-sum(c)-sum(H(d[i]-2-c[i-1]-c[i]+p) for i in range(4))+p
               for p in range(1,min(c)+1))

def insquare(x,i,j):
    return any(x.f[w]&x.f[j]&~(1<<i) for w in values(x.f[i]) if w!=j)

def canflag(x,i,j):
    # i is positive v with c_F(vx)=3, j is the heavy neighbour u.
    if x.C[i]!=3 or x.X[i]!=3 or x.leave[i]>1 or x.hi[i]<2:
        return False
    # c_F(u,v)=4.  w_x(u)>=2 as d_F(u)>=8 and c(uv)=4? at ux use local.
    minw=x.lo.copy()
    minw[i]=2
    return star(x.a,weights=minw)<=7

def probe(V):
    K=Counter()
    for x in V:
        F=[(i,j) for i in range(x.n) for j in values(x.f[i]) if canflag(x,i,j)]
        if not F:continue
        K[x.delta]+=1
        if x.delta>=-1:
            print(x.line,x.delta,[(i,j,x.C[j],insquare(x,i,j)) for i,j in F])
    print(K)
if __name__=='__main__':
    V=relax(list(states()))
    stats(V)
    probe(V)
