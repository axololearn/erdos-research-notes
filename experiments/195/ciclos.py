"""Search finite quotient orderings for a fixed initial word."""
import sys
from itertools import combinations
from minimos import Grid

class Residues(Grid):
    def __init__(self,m):
        super().__init__(0,m-1)
        self.cyclic=[]
        for a in range(m):
            for q in range(1,m):
                u=tuple((a+i*q)%m for i in range(4))
                if len(set(u))==4:self.cyclic.append(tuple(-x for x in self.order(u)))
    def triples(self,P):
        m=self.N
        for a in P:
            for q in range(1,m):
                u=tuple((a+i*q)%m for i in range(1,4))
                if len(set(u))==3:yield tuple(-x for x in self.order(u))
    def demands(self,P):
        for i,a in enumerate(P):
            for b in P[i+1:]:
                c,d=2*b-a,3*b-2*a
                if c in P:
                    if P.index(c)>P.index(b) and (d not in P or P.index(d)>P.index(c)):
                        yield ()
                    continue
                if d in P:continue
                assert d%self.N!=c%self.N
                yield (self.edge(d%self.N,c%self.N),)
    def prefix(self,P,timeout=1):
        assert not P or max(P)-min(P)<self.N
        return self.solve(self.cyclic+list(self.triples(P))+list(self.demands(P)),timeout=timeout)
if __name__=='__main__':
    for m in map(int,sys.argv[1:]):
        g=Residues(m)
        for p in ((),(0,1),(0,1,4),(0,1,5,6),(0,1,-1),(0,1,-1,3,-2)):
            if p and max(p)-min(p)>=m:continue
            r=g.prefix(p,timeout=2)
            print(m,p,r if type(r)==str else 'yes',flush=True)
