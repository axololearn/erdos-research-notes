"""Discovery only. Seek short temporal comparisons on a longer arithmetic grid."""
from centros import search
from subprocess import run,TimeoutExpired
from pathlib import Path
import sys

def trim(n,m,r):
    data=search(n,m,cnf_only=True)
    L=data.splitlines()[1:]
    B=2*n+m
    def valid(line):
        if line.count(' ')>1:return True
        a,b=divmod(abs(int(line.split()[0])),B)
        return a>=n-r and b<n+m+r
    L=[line for line in L if valid(line)]
    return f'p cnf {B*B} {len(L)}\n'+'\n'.join(L)+'\n'

def probe(n,m,r):
    try:out=run(['z3','-in','-dimacs'],input=trim(n,m,r),capture_output=True,text=True,timeout=2)
    except TimeoutExpired:return 'limit'
    return 'no' if 'UNSAT' in out.stdout else 'unknown'
if __name__=='__main__':
    for m in map(int,sys.argv[1:]):
        n=max(40,3*m+4)
        lo,hi=0,n+1
        while hi>lo+1:
            k=(lo+hi)//2
            if probe(n,m,k)=='no':hi=k
            else:lo=k
        print(m,n,hi,round(hi/(m+1),4),flush=True)
