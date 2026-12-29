"""Search only. Consecutive arithmetic blocks of three time ranges."""
from itertools import combinations
from subprocess import run,TimeoutExpired
import sys
def search(n,m=2,r=None,timeout=5,verbose=0,cnf_only=False):
    if r is None:r=n
    L=list(range(-m-r,n))
    def edge(a,b):
        return ((a+m+r)*len(L)+(b+m+r) if a<b else -((b+m+r)*len(L)+(a+m+r)))
    def region(i):return int(i<0)+int(i< -m)
    clauses=[]
    def add(*l):clauses.append(' '.join(map(str,l))+' 0')
    for i in L:
        for j in range(i+1,n):
            if region(i)>region(j):add(edge(j,i))
        for d in range(1,(n-i-1)//3+1):
            p=[edge(i+k*d,i+(k+1)*d) for k in range(3)]
            add(*p);add(*[-x for x in p])
    for x,y,z in combinations(L,3):
        if region(x)!=region(z): continue
        a,b,c=edge(x,y),edge(y,z),edge(z,x)
        add(a,b,c);add(-a,-b,-c)
    cnf=f'p cnf {len(L)**2} {len(clauses)}\n'+'\n'.join(clauses)+'\n'
    if cnf_only:return cnf
    try:out=run(['z3','-in','-dimacs'],input=cnf,capture_output=True,text=True,timeout=timeout)
    except TimeoutExpired:return 'time'
    if 'UNSAT' in out.stdout:return 'unsat'
    if 'SAT' not in out.stdout:raise RuntimeError(out)
    true={int(x) for row in out.stdout.splitlines() if row.startswith('v ') for x in row[2:].split()}
    order=sorted(L,key=lambda i:sum(edge(a,i) in true for a in L if a!=i))
    t={x:i for i,x in enumerate(order)}
    assert list(map(region,order))==sorted(map(region,order))
    for i in L:
        for d in range(1,(n-i-1)//3+1):
            p=[t[i+k*d] for k in range(4)]
            assert p!=sorted(p) and p!=sorted(p,reverse=True)
    return order if verbose else 'sat'
if __name__=='__main__':
    a,b,c,m,r,timeout,v=map(int,sys.argv[1:])
    for n in range(a,b+1,c):
        res=search(n,m,r or None,timeout,v)
        print(n,m,r or n,res,flush=True)
        if res=='unsat':break
