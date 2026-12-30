"""Enumerate possible rung subdivisions inside small networks with a diagonal."""
from itertools import combinations, product
from ladder import graph, brute, compositions

def check(a,b,c,h):
    g = graph(a,b,c)
    s=[0]
    x,y=0,1+sum(a)
    for i,t in enumerate(h):
        if i:
            x+=a[i-1]
            y+=b[i-1]
            s.append(s[-1]+a[i-1]+b[i-1])
        g[x].remove(y)
        g[y].remove(x)
        u=x
        for _ in range(t-1):
            v=len(g)
            g.append({u})
            g[u].add(v)
            u=v
        g[u].add(y)
        g[y].add(u)
    actual=set.union(*brute(g))
    internal={s[j]-s[i]+h[i]+h[j] for i,j in combinations(range(len(h)),2)}
    P=set()
    for e in product(range(2),repeat=len(a)):
        w=(0,*e,1)
        z=c+sum(y if u else x for u,x,y in zip(e,a,b))
        z+=sum(t for t,u,v in zip(h,w,w[1:]) if u!=v)
        P.add(z)
    assert internal | P == actual
    assert (len({z%2 for z in P})==2)==any(z%2 for z in internal)

def main(limit):
    for n in range(4,limit+1):
        total=0
        for k in range(1,(n-2)//2+1):
            # Sum of positive costs a,b,c,h equals n + k
            for t in compositions(n+k,3*k+2):
                check(t[:k],t[k:2*k],t[2*k],t[2*k+1:])
                total+=1
        print(n,total,flush=True)

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 12)
