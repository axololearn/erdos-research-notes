"""Rebuild the degree-six computation and audit tournament coverage."""
from pathlib import Path
from subprocess import run
import sys
from tempfile import TemporaryDirectory
from ast import literal_eval
from collections import defaultdict

root=Path(__file__).resolve().parent
def execute(args,data=None):
    return run(args,input=data,check=True,capture_output=True,text=True).stdout

def main():
    with TemporaryDirectory() as d:
        paths={}
        for name in ('torneos','review_canon','pesos'):
            paths[name]=Path(d)/name
            run(['c++','-std=c++17','-O3',root/(name+'.cpp'),'-o',paths[name]],check=True)
        counts={}
        for line in execute([sys.executable,root/'review_tournaments.py']).splitlines():
            n,pair=line.split(' ',1)
            count,remainder=literal_eval(pair)
            assert remainder==0 and count>0
            counts[int(n)]=count
        pool=defaultdict(list)
        for line in execute([paths['torneos']]).splitlines():
            n,s=line.split(' ')
            pool[int(n)].append(s+'\n')
        assert set(pool)==set(counts)==set(range(1,12))
        records=0
        for n in range(1,12):
            data=''.join(pool[n])
            assert len(pool[n])==counts[n]
            distinct=execute([paths['review_canon'],str(n)],data)
            assert list(map(int,distinct.split()))==[n,counts[n]]
            out=execute([paths['pesos'],str(n)],data)
            a,b,c,e,m=map(int,out.split())
            assert a==n and b==counts[n] and c>=e>0 and 0<m<2*10**9
            print(out.strip(),flush=True)
            records+=e
        print(sum(counts.values()),records)
if __name__=='__main__':
    main()
