"""Rebuild the 184 input files, text LRAT proofs and their checked RUP fragments."""
from pathlib import Path
from itertools import combinations
from testigos import area
from tempfile import TemporaryDirectory
import subprocess as sp
from hashlib import sha256
import sys

assert __debug__
src=Path(__file__).resolve().parent
zipfile=Path(sys.argv[1]).resolve()
solver=Path(sys.argv[2]).resolve()
def digest(file):return sha256(file.read_bytes()).hexdigest()
def run(*a,**kw):return sp.run(a,check=True,**kw)
table={}
for row in (src/'libres.tsv').read_text().splitlines()[1:]:
    key,*vals=row.split()
    assert key not in table and len(vals)==5
    table[key]=vals
assert len(table)==184
limit=11
if len(sys.argv)>3:
    assert sys.argv[3]=="--large"
    limit=16
    key,*vals=(src/'libres-12.tsv').read_text().splitlines()[1].split()
    table[key]=vals
with TemporaryDirectory() as temp:
    root=Path(temp)
    run(sys.executable,src/'realiza.py',zipfile,root)
    def read(key):
        return [tuple(map(int,t.split())) for t in (root/(key+'.txt')).read_text().splitlines()]
    assert all(area(*a)*area(*b)>0 for a,b in zip(combinations(read('k6_n20'),3),
        combinations(read('k6_n20_shrink_test'),3),strict=True))
    cases=[root/(name+'.txt') for name in ('catorce','k6_n16','k6_n17','k6_n18','k6_n19','k6_n19_shrink_test','k6_n20')]
    cases.append(src/'treinta-dos.txt')
    run(sys.executable,src/'celdas-libres.py',root,str(limit),'2',*cases,stdout=sp.DEVNULL)
    inputs=sorted(root.glob('*.cnf'))
    assert {p.name for p in inputs}==set(table)
    for cmd in ('filtra','rup'):
        run('clang++','-std=c++17','-O3',src/(cmd+'.cpp'),'-o',root/cmd)
    matched=0
    for cnf in inputs:
        nv,nc,empty,h1,h2=table[cnf.name]
        with cnf.open() as f:assert f.readline().split()==['p','cnf',nv,nc]
        assert digest(cnf)==h1,cnf
        proof=root/'curr.lrat'
        flt=root/'curr.flt'
        status=sp.run([solver,'-q','--lrat','--no-binary',cnf,proof],stdout=sp.PIPE)
        assert status.returncode==20 and b's UNSATISFIABLE' in status.stdout,cnf
        with flt.open('wb') as f:run(root/'filtra',cnf,proof,stdout=f,stderr=sp.PIPE)
        msg=run(root/'rup',cnf,flt,stdout=sp.PIPE,text=True).stdout.strip()
        assert msg.startswith('RUP, empty clause at '),cnf
        same=digest(proof)==h2
        if same:assert msg.split()[-1]==empty
        matched+=same
        print(cnf.name,msg,'original' if same else 'other valid trace',flush=True)
    print(len(inputs),'RUP;',matched,'exact LRAT matches')
