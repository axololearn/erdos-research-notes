"""Regenerate the three SAT proofs. Requires CaDiCaL 3.0.1 and C++17."""
from hashlib import sha256
from pathlib import Path
from subprocess import run
import sys
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
JOBS=[
    ('triangulo.py',['15'],'275262a607627691327c76d45be95cd7ad876fe6032a58e9216bc70b16e79d63'),
    ('orejas.py',[],'d72c51fbdf6f9822a48cff9ffa1f27b7627a73bdcb4b0656d23f6dc45a237add'),
    ('orejas.py',['--una'],'90511434041af47efbf52a04c9f03a49faa3442750dc06b44efc5c221a15cc3d')
]

def verify(solver='cadical'):
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    print('CaDiCaL',run([solver,'--version'],capture_output=True,text=True,check=True).stdout.strip(),flush=True)
    with TemporaryDirectory() as temp:
        work=Path(temp)
        for name in ['rup','filtra']:
            run(['c++','-std=c++17','-O3',HERE/(name+'.cpp'),'-o',work/name],check=True)
        for gen,args,expected in JOBS:
            print(gen,*args,expected,flush=True)
            cnf,trace,strict=[work/item for item in ['out.cnf','out.lrat','strict.lrat']]
            with cnf.open('wb') as f:
                run([sys.executable,HERE/gen,*args],stdout=f,check=True)
            assert sha256(cnf.read_bytes()).hexdigest()==expected
            result=run([solver,'-q','--lrat','--no-binary',cnf,trace],capture_output=True,text=True)
            if result.returncode!=20:
                raise RuntimeError((result.returncode,result.stdout,result.stderr))
            if '--una' in args:
                with strict.open('wb') as f:
                    run([work/'filtra',cnf,trace],stdout=f,check=True)
                source=strict
            else:
                source=trace
            out=run([work/'rup',cnf,source],check=True,text=True,capture_output=True)
            assert out.stdout.startswith('RUP, empty clause at ')
            print(out.stdout.strip(),flush=True)
            trace.unlink()

if __name__=='__main__':
    verify(*sys.argv[1:])
