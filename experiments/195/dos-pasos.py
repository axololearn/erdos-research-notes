"""Candidato de dos etapas. Sólo control de marcadores y dígitos."""
from itertools import combinations,product
def lin(x,y,a,b):
    return tuple(a*i+b*j for i,j in zip(x,y))
zero=(0,)*6
x,y,u,m,v,g=[tuple(int(i==j) for i in range(6)) for j in range(6)]
r=lin(x,y,2,-1)
l=lin(v,r,2,-1)
chain=[zero,y,u,x,m,v,g,l]
P=[]
for i,j in zip(chain,chain[1:]):
    P.extend([lin(i,j,3,-2),lin(i,j,2,-1)])
P.append(lin(l,v,2,-1))
Q=P+[r,l,g,v,m,lin(y,x,2,-1),x,u,y,zero]
assert len(set(Q))==len(Q)
triples=[(i,j,k) for i,j,k in combinations(range(len(Q)),3) if lin(Q[j],Q[i],2,-1)==Q[k]]
print('triples',triples)
print('arcos',[(i,j,Q.index(lin(P[j],P[i],2,-1))) for i,j in combinations(range(len(P)),2) if lin(P[j],P[i],2,-1) in chain])
for F in [P,Q]:
    Ed=[(lin(b,a,2,-1),lin(b,a,3,-2)) for a,b in combinations(F,2)]
    E=Ed[:]
    while E:
        sinks={d for c,d in E}-{c for c,d in E}
        if not sinks:break
        E=[(c,d) for c,d in E if d not in sinks]
    print(len(E), [i for i,e in enumerate(Ed) if e in E][:10])
    assert not E
assert triples==[(2*i,2*i+1,Q.index(p)) for i,p in enumerate(chain[:-1])]+[(14,16,18),(15,21,23)]
assert [(i,j) for i,j in combinations(range(len(P)),2) if lin(P[j],P[i],2,-1) in chain]==[(2*i,2*i+1) for i in range(7)]
assert {4*b-a for a,b in product(range(4),range(2)) if a>=b}==set(range(-3,4))
assert {4*b-a for a,b in product(range(4),repeat=2)}==set(range(-3,13))
