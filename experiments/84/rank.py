"""Decode cycle records by enumerating simple paths and cycles of weighted kernels."""
from itertools import combinations,product
from random import Random

def edge(g,x,y,w):
    assert w>0 and x!=y and y not in g[x]
    g[x][y]=g[y][x]=w

def ladder(g,base,a,b,r,scale):
    m=len(r)
    for i,w in enumerate(r):
        edge(g,base+i,base+m+i,scale*w)
    for i,(x,y) in enumerate(zip(a,b)):
        edge(g,base+i,base+i+1,scale*x)
        edge(g,base+m+i,base+m+i+1,scale*y)

def spectrum(g):
    out=set()
    def walk(s,x,seen,total):
        for y,w in g[x].items():
            if y==s and seen.bit_count()>=3:
                out.add(total+w)
            if y>s and not (seen>>y&1):
                walk(s,y,seen|1<<y,total+w)
    for s in range(len(g)):
        walk(s,s,1<<s,0)
    return out

def choose(b,L,rng):
    t=[rng.randrange(2*L,3*L) for _ in range(b)]
    p=[0]+[rng.randrange(L) for _ in range(b)]
    a=[u+y-x for u,x,y in zip(t,p,p[1:])]
    r=[rng.randrange(4*L,5*L) for _ in range(b+1)]
    return a,t,r

def prism(data,U,V):
    a,b,r=data
    m=len(r)
    g=[{} for _ in range(2*m)]
    ladder(g,0,a,b,r,1)
    edge(g,0,m-1,U)
    edge(g,m,2*m-1,V)
    return g

def network(parts,L):
    widths=[100*len(a)*L for a,_,_ in parts]
    W=sum(widths)
    h=len(parts)
    g=[{} for _ in range(h+2+sum(2*len(r) for _,_,r in parts))]
    base=h+2
    edge(g,0,1,4*W)
    for u,(a,b,r) in enumerate(parts,1):
        m=len(r)
        ladder(g,base,a,b,r,4)
        edge(g,u,base,4)
        edge(g,u,base+m-1,6)
        edge(g,0,base+m,4)
        edge(g,0,base+2*m-1,5)
        edge(g,u,u+1,widths[u-1])
        base+=2*m
    return g,widths

def resolve(s,p,r):
    a=[]; b=[]
    for i in range(len(r)-1):
        z=s[i+1]-s[i]
        d=p[i+1]-p[i]
        if (z+d)%2:return
        a.append((z+d)//2)
        b.append((z-d)//2)
    return a,b,r

def open_decode(record,widths,L):
    c=4*sum(widths)
    for width in widths:
        m=1+width//(100*L)
        words={x-c for x in record if c<x<=c+width}
        c+=width
        P,X,Y,Q=[sorted((x-j)//4 for x in words if (x-j)%4==0) for j in (8,9,10,11)]
        assert len(P)==len(Q)==m
        Q.reverse()
        S=Q[0]-P[0]
        r=[(x+y-S)//2 for x,y in zip(P,Q)]
        X=X[:m]; Y=Y[:m]
        if len(X)!=m or len(Y)!=m:return
        s=[x-z for x,z in zip(P,r)]
        pairs=[[x for x in X if S+2*z-x in Y] for z in r]
        if any(len(t)!=1 for t in pairs):return
        p=[t[0]-pairs[0][0]-z+r[0] for z,t in zip(r,pairs)]
        yield resolve(s,p,r)

def closed_decode(record,b,L):
    bands=[{x for x in record if i*b*L<=x<(i+30)*b*L} for i in (0,100,300,400)]
    assert set.union(*bands)==record
    T,upper,lower,M=bands
    U0=min(upper); V0=min(lower); K=U0+V0
    E={x-U0 for x in upper if 0<x-U0<11*L}
    J={x-V0 for x in lower if 0<x-V0<11*L}
    count=b*(b+1)//2
    if any(len(z)!=count for z in (T,M,E,J)):return
    table={}
    for e in E:
        for j in J:
            table.setdefault(e+j,[]).append((e,j))
    found={}
    for t in T:
        for m in M:
            for e,j in table.get(t+m-K,()):
                delta=(t-m+K)//2
                if delta in found:return
                found[delta]=((e+j)//2,(j-e)//2)
    if len(found)!=count:return
    S=max(found)
    complementary=[(d,S-d) for d in found if d<S-d and S-d in found]
    if len(complementary)!=b-1:return
    for choices in product(*complementary):
        s=[0,*sorted(choices),S]
        dist={y-x for x,y in combinations(s,2)}
        if dist!=set(found):continue
        p=[0]+[found[d][1] for d in s[1:]]
        R0=(found[s[1]][0]+found[s[2]][0]-found[s[2]-s[1]][0])//2
        r=[R0]+[found[d][0]-R0 for d in s[1:]]
        if any(found[s[j]-s[i]]!=(r[i]+r[j],p[j]-p[i]) for i,j in combinations(range(b+1),2)):
            continue
        data=resolve(s,p,r)
        if data:
            yield data,U0-sum(data[0]),V0-sum(data[1])

def main():
    rng=Random(843)
    L=10**10
    for b in range(2,10):
        for _ in range(20):
            U=100*b*L+rng.randrange(L);V=300*b*L+rng.randrange(L)
            data=choose(b,L,rng)
            record=spectrum(prism(data,U,V))
            out=list(closed_decode(record,b,L))
            assert (data,U,V) in out and len(out)<=2**(b-1)
            reflected=tuple(row[::-1] for row in data)
            assert len(out)==2 and (reflected,U,V) in out
            a,t,r=data
            s=[0]
            for x,y in zip(a,t):s.append(s[-1]+x+y)
            diffs={y-x for x,y in combinations(s,2)}
            assert all(abs(s[-1]-x-y) not in diffs for x in s[1:-1] for y in s[1:-1])
        print('prism',b,20,len(record),len(out),flush=True)
    for bs in ((1,), (1,2), (2,4,5), (1,2,3,4,5), (6,7,8)):
        for _ in range(3):
            parts=[choose(b,L,rng) for b in bs]
            g,W=network(parts,L)
            record=spectrum(g)
            assert list(open_decode(record,W,L))==parts
            k=sum(b+3 for b in bs)
            assert sum(map(len,g))//2-len(g)+1==k
            assert sum(sum(ns.values()) for ns in g)//2<=600*k*L
        print('network',bs,3,len(record),flush=True)

if __name__=='__main__':
    main()
