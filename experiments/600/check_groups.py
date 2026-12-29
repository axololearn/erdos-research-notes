"""Small checks for the assignments and the switch in notes/600/cuadruplas.md."""
from collections import Counter, defaultdict
from itertools import combinations, product
from random import Random

def codes(k):
    q = 2**k
    masks = [defaultdict(list) for _ in range(4)]
    classes = [{} for _ in range(4)]
    for g in range(q**3):
        a,b,c,d,f = (g >> i & 1 for i in range(5))
        index = g >> 3
        pos, shift = divmod(index, q // 4)
        forms = [c*q*q//2 + pos, a*q*q//2 + (pos + shift)%(q*q//2)]
        for t,s in product(range(2), repeat=2):
            centre = g*4+2*t+s
            labels = [(a,b), (a^b,c), (s,s^d), (s^t,s^t^f)]
            for h,(i,j) in enumerate(labels):
                p = forms[h] if h<2 else len(classes[h].get((i,j),[]))%(q*q)
                classes[h].setdefault((i,j),[]).append(centre)
                masks[h][(i,j,p)].append(centre)
    for table in masks:
        assert len(table)==4*q*q and set(map(len,table.values()))=={q}
    cols = [{z:key for key,row in table.items() for z in row} for table in masks]
    for first,second in combinations(cols,2):
        for i,j in product(range(2),repeat=2):
            count=Counter((first[z][i],second[z][j]) for z in first)
            assert len(count)==4 and set(count.values())=={q**3}
    def seen(table,x,y):
        i,j,p=table[x]
        a,b,r=table[y]
        return (i==a or j==b) and (i,j,p)!=(a,b,r)
    for x,y in combinations(range(4*q**3),2):
        assert any(seen(t,x,y) for t in cols) == (x^1!=y)
    for z in range(4*q**3):
        if z%4 < 2:
            assert not any(seen(table,z,z^(3 if h==2 else 2))
                           for h,table in enumerate(cols))
    print(q, 'class and form assignments verified', 4*q**3, 'centres')
    return masks

def small():
    # GF(4), represented by the basis 1,w with w^2=w+1.
    q=4
    codes4=codes(2)
    rng=Random(600)
    def mul(a,b):
        return 0 if not a*b else 1+(a+b-2)%3
    def Q(x,y):
        return mul(x,x)^mul(x,y)^mul(2,mul(y,y))
    assert Counter(Q(i,j) for i,j in product(range(q),repeat=2))=={0:1,1:5,2:5,3:5}
    n=20*q**3+1
    o=n-1
    N=[set() for _ in range(n)]
    def link(x,y):
        assert x!=y and y not in N[x]
        N[x].add(y)
        N[y].add(x)
    for h,table in enumerate(codes4):
        offset=(4+4*h)*q**3
        parts=[]
        for part in range(4):
            first=list(range(offset+part*q**3,offset+(part+1)*q**3))
            last=[]
            for z in range(q):
                row=first[z::q]
                rng.shuffle(row)
                last+=row
            parts.append([first,last])
        for (i,j,p),row in table.items():
            rng.shuffle(row)
            a,b=divmod(p,q)
            for r,c in enumerate(row):
                for u,v in product(range(q),repeat=2):
                    x=Q(u,v)^mul(a,u)^mul(b,v)^r
                    P=parts[i][j][(u*q+v)*q+x]
                    L=parts[2+j][i][((a^v)*q+(b^u))*q+(r^Q(u,v))]
                    link(P,L);link(P,c);link(L,c)
    C=range(4*q**3)
    for x in C:
        link(o,x)
        if x%2==0:
            link(x,x^1)
    def count(x,y):
        return len(N[x]&N[y])
    def check_edges():
        return Counter(count(x,y) for x in range(n) for y in N[x] if x<y)
    initial=check_edges()
    assert set(initial)=={1}
    D=[(x,x^2) for x in C if x%4<2]
    assert {count(x,y) for x,y in D}=={2*q+1}
    small_pairs=Counter(count(x,y) for x,y in combinations(range(n),2)
                        if y not in N[x] and count(x,y)<3)
    # Relabel the edges to the third copy from the chosen centres.
    old=N
    N=[set() for _ in range(n)]
    def route(x,y):
        return x^1 if x in C and x%4>=2 and 12*q**3<=y<16*q**3 else x
    for x,neighbors in enumerate(old):
        for y in neighbors:
            if x<y:
                link(route(x,y),route(y,x))
    assert check_edges()==initial
    for x,y in D:
        assert N[x]&N[y]=={o}
        link(x,y)
    final=check_edges()
    assert sum(final.values())==initial[1]+len(D)
    assert set(final)=={1,2} and final[2]==len(C)
    print('q=4 edges by triangle count',dict(initial),dict(final))
    print('small nonedge codegrees before switch (no asymptotic guarantee)',dict(small_pairs))

if __name__=='__main__':
    small()
    codes(3)
