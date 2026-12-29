"""The forced component if every square in a Wagner link has another center."""
from itertools import combinations

def forced():
    V=range(21)
    # 0 origin, 1–8 link, 9–12 other centers, 13–20 outside vertices.
    x=lambda i:1+i%8
    a=lambda i:9+i%4
    y=lambda i:13+i%8
    g=[set() for _ in V]
    def add(i,*lst):
        for j in lst:
            assert i!=j
            g[i].add(j)
            g[j].add(i)
    for i in range(8):
        add(x(i),0,x(i+1),x(i+4),a(i),a(i-1),y(i),y(i-1))
        add(y(i),a(i-1),a(i+1),y(i+1),y(i+2))
    return g

def five(g,s=()):
    if len(s)==len(g):
        return s
    for c in range(min(5,max(s,default=-1)+2)):
        if all(s[i]!=c for i in g[len(s)] if i<len(s)):
            r=five(g,s+(c,))
            if r:return r

def check():
    g=forced()
    V=range(len(g))
    assert all(len(S)==8 for S in g)
    assert all(len(g[i]&g[j])==3 for i in V for j in g[i])
    c=five(g)
    print('colouring',c)
    if c:
        assert all(c[i]!=c[j] for i in V for j in g[i])

if __name__=='__main__':
    check()
