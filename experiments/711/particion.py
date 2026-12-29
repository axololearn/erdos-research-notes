"""Comprobación finita de partición, recuperación por orientación y productos."""
from collections import Counter, defaultdict
from math import gcd
from saltos import prime

if not __debug__:
    raise RuntimeError("La comprobación necesita las aserciones de Python")


def example(n,L,z):
    # Saltos positivos, sin el factor común y con diferencia fija.
    table={p*t:(p,t) for p in range(n//2+1,n+1) if prime(p) for t in range(1,L+1)}
    vertices={}
    edge=[]
    for a,(p,t) in table.items():
        if a-z not in table:
            continue
        q,u=table[a-z]
        if p==q or gcd(t,u)>1:
            continue
        i=vertices.setdefault((1,p),len(vertices))
        j=vertices.setdefault((-1,q),len(vertices))
        edge.append([i,j,t,u])
    nodes=[(*v,1,1) for v in vertices]
    return nodes,edge


def incidences(edges):
    adj=defaultdict(list)
    for e,(i,j,t,u) in enumerate(edges):
        adj[i].append((e,0))
        adj[j].append((e,1))
    return adj


def split(nodes,edges):
    # Parámetros de ensayo. La fracción mínima es 1/2 y el divisor mínimo es 4.
    for v,star in incidences(edges).items():
        for side in (0,1):
            for h in range(4,1+max(edges[e][2+(o^side)] for e,o in star)):
                hits=[(e,o) for e,o in star if edges[e][2+(o^side)]%h==0]
                if 2*len(hits)<len(star):
                    continue
                new=list(nodes[v])
                new[2+side]*=h
                w=len(nodes)
                nodes.append(tuple(new))
                for e,o in hits:
                    edges[e][o]=w
                    edges[e][2+(o^side)]//=h
                return True
    return False


def verify(n,L,z):
    nodes,edges=example(n,L,z)
    initial=len(nodes)
    assert edges
    while split(nodes,edges):
        pass
    bad=Counter()
    dec={}
    blocked=set()
    for e,row in enumerate(edges):
        for o in (0,1):
            v,w=row[o],row[1-o]
            T,U=row[2+o],row[3-o]
            sg,p,a,b=nodes[v]
            opp,q,c,d=nodes[w]
            assert sg==-opp and p!=q
            assert a*d*T*p-b*c*U*q==sg*z and gcd(a*d*T,b*c*U)==1
            if d>b*U:
                bad[w]+=1
                blocked.add(e)
            else:
                assert d==1+(sg*z*pow(a*T*p,-1,b*U)-1)%(b*U)
                assert (v,T,U) not in dec
                dec[v,T,U]=w
    assert max(bad.values(),default=0)<=1
    good=[row for i,row in enumerate(edges) if i not in blocked]
    graph=incidences(good)
    counts=[0]*4
    def visit(v,s,d,A,B,C,H,J):
        for e,o in graph[v]:
            row=good[e]
            w=row[1-o]
            T,U=row[2+o],row[3-o]
            if max(gcd(T,J),gcd(U,H))>=4:
                continue
            t=T*nodes[v][2]*nodes[w][3]
            u=U*nodes[v][3]*nodes[w][2]
            X,Y,Z=A*t,B*u,C*t+nodes[v][0]*B
            assert nodes[s][1]*X-nodes[w][1]*Y==z*Z
            assert gcd(H*T,J*U)<=4**(2*d)
            assert X*nodes[s][3]*nodes[w][2]*J*U==Y*nodes[s][2]*nodes[w][3]*H*T
            assert dec[v,T,U]==w
            counts[d]+=1
            if d<3:
                visit(w,s,d+1,X,Y,Z,H*T,J*U)
    for v in list(graph):
        visit(v,v,1,1,1,0,1,1)
    print(n,L,z,"aristas",len(edges),"particiones",len(nodes)-initial,
          "cargas",sum(bad.values()),"recorridos",counts[1:])


if __name__=="__main__":
    for case in ((151,35,13),(401,99,17),(1009,240,97)):
        verify(*case)
