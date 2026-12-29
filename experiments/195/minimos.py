"""Exploratory SAT on dilation-invariant temporal patterns, not a certificate."""
from itertools import combinations,permutations
from subprocess import run,TimeoutExpired
from pathlib import Path
import sys
class Grid:
    def __init__(self,L,R):
        self.L=L;self.R=R;self.N=R-L+1
        self.els=range(L,R+1)
        self.base=[]
        def add(*x):self.base.append(tuple(x))
        for i in self.els:
            for d in range(1,(R-i)//3+1):
                p=[self.edge(i+k*d,i+(k+1)*d) for k in range(3)]
                add(*p);add(*[-x for x in p])
        for i,j,k in combinations(self.els,3):
            a,b,c=self.edge(i,j),self.edge(j,k),self.edge(k,i)
            add(a,b,c);add(-a,-b,-c)
        self.form=''.join(' '.join(map(str,p))+' 0\n' for p in self.base)
    def edge(self,i,j):
        n=self.N;x=i-self.L;y=j-self.L
        assert i!=j and i in self.els and j in self.els
        return n*x+y if i<j else -(n*y+x)
    def order(self,v):return [self.edge(i,j) for i,j in zip(v,v[1:])]
    def first(self,v):return [(self.edge(v,i),) for i in self.els if i!=v]
    def solve(self,extra,timeout=3,file=None):
        e=list(extra)
        cnf=f'p cnf {self.N**2} {len(self.base)+len(e)}\n'+self.form+''.join(' '.join(map(str,p))+' 0\n' for p in e)
        if file:Path(file).write_text(cnf)
        try:out=run(['z3','-in','-dimacs'],input=cnf,capture_output=True,text=True,timeout=timeout)
        except TimeoutExpired:return 'limit'
        if 'UNSAT' in out.stdout:return 'unsat'
        if 'SAT' not in out.stdout:raise RuntimeError(out)
        true={int(x) for row in out.stdout.splitlines() if row.startswith('v ') for x in row[2:].split()}
        order=sorted(self.els,key=lambda i:sum(self.edge(a,i) in true for a in self.els if a!=i))
        assert all(self.edge(i,j) in true for i,j in combinations(order,2))
        assert all(any(x in true for x in p) for p in e+self.base)
        return order
    def copies(self,v,anchor=False):
        lo=min(v);hi=max(v)
        for d in range(1,(self.N-1)//(hi-lo)+1):
            for z in (d,-d):
                x=min(z*lo,z*hi);y=max(z*lo,z*hi)
                for a in ([0] if anchor else range(self.L-x,self.R-y+1)):
                    if a+x>=self.L and a+y<=self.R:yield tuple(a+z*i for i in v)
    def forbid(self,v,anchor=False):
        return [tuple(-u for u in self.order(p)) for p in self.copies(v,anchor)]
    def decline(self,v,anchor=False):
        tail=v[-1]
        extra=[(x,) for x in self.order(v)]
        for p in self.copies(v,anchor):
            if tail in p:continue
            extra.append(tuple(-u for u in self.order(p+(tail,))))
        return extra
if __name__=='__main__':
    for n in map(int,sys.argv[1:]):
        g=Grid(-n,n)
        for v in [(0,1,3,2),(0,3,1,2),(0,2,1,3),(3,0,1,2)]:
            for anchor in (True,False):
                ret=g.solve(g.first(0)+g.forbid(v,anchor),timeout=2)
                print(n,v,anchor,ret if type(ret)==str else 'possible',flush=True)
