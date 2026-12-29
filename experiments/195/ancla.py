"""Finite search for a central cut and a positive binary ray. Discovery only."""
from itertools import combinations
from subprocess import run,TimeoutExpired
import sys

def search(n,q=4,offset=1,timeout=3,extra=()):
    ns=range(-n,n+1); clauses=[]; ids={}
    def var(x):
        return ids.setdefault(x,len(ids)+1)
    def add(*lits):
        clauses.append(" ".join(map(str,lits))+" 0")
    def cmp(a,b):
        if a>b:return -cmp(b,a)
        return var(('c',a,b))
    def node(a,b):
        d=(a-b)&(b-a)
        return (-1 if (a//d)%2 else 1)*var(('n',d,a%d))
    for i in range(1,n+1):
        add(cmp(i,0) if i%q==offset else cmp(0,i))
        for j in range(i+1,n+1):
            v=cmp(i,j);w=node(i,j)
            add(-v,w);add(v,-w)
    for a in ns:
        for h in range(1,(n-a)//3+1):
            v=[cmp(a+i*h,a+(i+1)*h) for i in range(3)]
            add(*v);add(*[-x for x in v])
    for x,y in extra:add(cmp(x,y))
    for a,b,c in combinations(ns,3):
        if a>0:break
        x,y,z=cmp(a,b),cmp(b,c),cmp(a,c)
        add(-x,-y,z);add(x,y,-z)
    cmd=['z3','-in','-dimacs']
    cnf=f'p cnf {len(ids)} {len(clauses)}\n'+'\n'.join(clauses)+'\n'
    try:r=run(cmd,input=cnf,capture_output=True,text=True,timeout=timeout)
    except TimeoutExpired:return 'time'
    if 'UNSAT' in r.stdout:return 'unsat'
    if 'SAT' not in r.stdout:raise RuntimeError(r)
    true={int(x) for row in r.stdout.splitlines() if row.startswith('v ') for x in row[2:].split()}
    def earlier(a,b):return cmp(a,b) in true
    order=sorted(ns,key=lambda i:sum(earlier(a,i) for a in ns if a!=i))
    assert all(earlier(a,b) for a,b in combinations(order,2))
    rank={a:i for i,a in enumerate(order)}
    assert all((rank[i]<rank[0])==(i%q==offset) for i in range(1,n+1))
    for a in ns:
        for h in range(1,(n-a)//3+1):
            v=[rank[a+i*h] for i in range(4)]
            assert v!=sorted(v) and v!=sorted(v,reverse=True)
    return order
if __name__=='__main__':
    print(search(*map(int,sys.argv[1:])))
