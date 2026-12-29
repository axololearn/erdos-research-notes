"""All 0/1/2-position patterns in exceptional pieces for dobles.md.
Python 3.10+, assertions enabled. No graph library or solver required.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb

if not __debug__:
    raise RuntimeError("Run without -O")


def check(triples, sizes):
    graph = {(i,b):set() for i,a in enumerate(sizes) for b in range(a)}
    for tri in triples:
        for x,y in combinations(tri,2):
            assert x[0]!=y[0] and x not in graph[y]
            graph[x].add(y)
            graph[y].add(x)
    for x,row in graph.items():
        assert all(len(row & graph[y]) == 1 for y in row)
    return len(triples)


def tetra(w):
    sizes = sorted(w,reverse=True)
    if sizes[2]==0:
        triangles = []
    elif sizes[3]==0 or sizes[0]==1:
        triangles = [[(0,0),(1,0),(2,0)]]
    else:
        triangles = [[(0,0),(1,0),(2,0)],[(0,1),(1,0),(3,0)]]
    z,d = w.count(0), w.count(2)
    assert check(triangles,sizes)>=1+(z==0 and d>=1)-comb(z,2)


def octa(w):
    sizes = sorted([w[i]+w[i+1] for i in range(0,6,2)],reverse=True)
    a,b,c = sizes
    if not c:
        cells = []
    elif a>=4 and c>=2:
        cells = [(2*x+y,x,y) for x,y in product(range(2),repeat=2)]
    elif b>=3 and c>=2:
        cells = [(0,0,0),(1,1,0),(0,2,1),(2,1,1)]
    elif a>=3 and c>=2:
        cells = [(0,0,0),(1,1,0),(2,0,1)]
    else:
        cells = [(x,x,0) for x in range(min(2,b))]
    z,d = w.count(0),w.count(2)
    lower = 2+d-d*z-comb(d,3)-comb(z,2)-sum(w[i]==w[i+1]==0 for i in range(0,6,2))
    assert check([list(enumerate(t)) for t in cells],sizes) >= lower


def constants():
    p,q=Q("0.0169"),Q("0.01725")
    assert p+Q(1,3000) <= q
    assert q/(1-q) < Q("0.018")
    assert Q(50,51)*(3-2*Q("0.018")) >= Q("2.8")
    assert (30*Q(3000,2999)+18)/4 <= Q("12.01")
    assert [m for m in range(1,30) if 27*((2*m+10)//11)<5*m] == [11,22]
    for m in (11,22):
        assert [b for b in range(1,m+1) if 2*b>=m-1 and 60*b<29*m] == ([5] if m==11 else [])
    cut = Q(12,23)
    for x in (p,q):
        assert Q(1,2)+2*x-13*x*x > cut
        assert Q(1,2)+Q(3,2)*x-Q("12.01")*x*x-5*x**3 > cut
    assert Q(5,9)*(1-3*q)>cut
    assert Q(6,11)*(1-Q(51,20)*q)*(1+Q("2.8")*p*p)>cut
    for x in (Q(17,1000),Q(52,3000)):
        assert Q(6,11)*(1-Q(8,3)*x)>Q(13,25)
        assert Q(1,2)+Q(3,2)*x-19*x*x>Q(13,25)


if __name__=="__main__":
    constants()
    for w in product(range(3),repeat=4):
        tetra(w)
    for w in product(range(3),repeat=6):
        octa(w)
    print("K4: 81; K222: 729; rational bounds: OK")
