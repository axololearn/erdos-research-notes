"""Check projections, transfer paths, endpoint decoding and the two-size tree identity."""
from collections import Counter
from functools import cache
from itertools import combinations,product

def state(a,b,c,d):
    return 8*a+4*b+2*c+d

def cert():
    v=(1000,219,308,115,343,219,179,115,455,192,308,115,313,192,179,115)
    for a,b,c,d in product((0,1),repeat=4):
        q=state(a,b,c,d)
        nxt=[state(b,a,d,c)]
        nxt.extend(state(b,x,d,y) for x,y in product((0,1),repeat=2) if not c*x)
        assert (119 if q else 200)*sum(v[t] for t in nxt)<=560*v[q]
    assert 14**2<8*5**2 and 200**4<8*119**4

def signals(m,L,R):
    row=[(i in L)+2*(i in R) for i in range(m)]
    def flags(i):
        def left(j):
            return int(next((row[k] for k in range(j,-1,-2) if row[k]),0)==1)
        def right(j):
            return int(next((row[k] for k in range(j,m,2) if row[k]),0)==2)
        return left(i-2),left(i-1),right(i),right(i+1)
    trace=[flags(i) for i in range(m+1)]
    assert not any(trace[0]) and not any(trace[m])
    moves=[]
    for i,x in enumerate(row):
        a,b,c,d=trace[i]
        e,f,g,h=trace[i+1]
        assert b==e and g==d
        if not x:
            assert a==f and c==h
            moves.append(0)
        else:
            assert f*c==0 and x==(1 if f else 2 if c else 3)
            moves.append(1+2*f+h)
    return tuple(moves),sum(map(any,trace))

def check_rows(m):
    possible=[(i,j) for i in range(m) for j in range(min(i,m-1-i)+1)]
    seen={}
    for mask in range(1<<len(possible)):
        pairs=[(i,j) for k,(i,j) in enumerate(possible) if mask>>k&1]
        L=frozenset(i-j for i,j in pairs)
        R=frozenset(i+j for i,j in pairs)
        code,K=signals(m,L,R)
        assert seen.setdefault(code,(L,R))==(L,R)
        H={i:max(h for k,h in pairs if i==k) for i,_ in pairs}
        assert K<=2*sum(H.values())
        pts=[(0,0),(3*m,0)]+[(3*i+1,3*j) for i,j in pairs]
        lengths={abs(x-y)+a+b if x!=y else abs(a-b) for (x,a),(y,b) in combinations(pts,2)}
        assert R=={x//3 for x in lengths if x%3==1}
        assert L=={m-1-x//3 for x in lengths if x%3==2}
        for h in (0,1,2):
            short=[(i,j) for i,j in pairs if H[i]<=h]
            assert {abs(i-k)+a+b for (i,a),(k,b) in combinations(short,2)
                    if i!=k and abs(i-k)+a+b>2*h}=={
                        k+b-i+a for i,a in short for k,b in short if k+b-i+a>2*h}
    return 1<<len(possible),len(seen)

@cache
def roots(n):
    def fill(t,lower):
        if t==0:
            yield ()
        for size in range(1,t+1):
            for branch in roots(size):
                if branch>=lower:
                    for tail in fill(t-size,branch):
                        yield (branch,)+tail
    return tuple(fill(n-1,()))

def points(tree,p=()):
    yield p
    for i,branch in enumerate(tree):
        yield from points(branch,p+(i,))

def dist(a,b):
    k=0
    while k<min(len(a),len(b)) and a[k]==b[k]:
        k+=1
    return len(a)+len(b)-2*k

def check_tree(n):
    data=set()
    for tree in roots(n):
        vertices=list(points(tree))
        for mask in range(1,1<<n):
            pts=[p for i,p in enumerate(vertices) if mask>>i&1]
            A=frozenset(map(len,pts))
            B=frozenset(dist(a,b) for a,b in combinations(pts,2))
            data.add((A,B))
            if not B:continue
            d=max(B)
            x,y=next((a,b) for a,b in combinations(pts,2) if dist(a,b)==d)
            path=sorted((p for p in vertices if dist(x,p)+dist(p,y)==d),key=lambda p:dist(x,p))
            t=min(range(d+1),key=lambda i:len(path[i]))
            S={i for i,p in enumerate(path) if p in pts}
            C={len(path[t])+abs(t-i) for i in S}
            assert {abs(i-j) for i,j in combinations(S,2)}<=B
            assert C<=A and len(A-C)<=n-1-d and max(A)-min(A)<=d
            if all(b%3==0 for b in B):
                classes={i%3 for i in A}
                assert len(classes)<=2
                if len(classes)==2:
                    depths={(len(x)+len(y)-dist(x,y))//2 for x,y in combinations(pts,2)
                            if (len(x)-len(y))%3}
                    assert len(depths)==1
    return len(roots(n)),len(data)

if __name__=='__main__':
    cert()
    for m in range(1,8):print('rows',m,*check_rows(m),flush=True)
    for n in range(1,10):print('trees',n,*check_tree(n),flush=True)
