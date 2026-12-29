"""Verify resolution chains in finite positive-ray lag problems, no SAT solver.
Assume the endpoints of the interval are 0 and N. A variable n*i+j
with i<j stands for 'i occurs before j'. True constants are simplified
in each generated clause, independently of the proof file.
"""
from pathlib import Path
from itertools import combinations

def axioms(N,P,Q):
    n=N+1
    # For each pair i<j, j*Q > P*i forces i before j.
    pairs=[[n*i+j if j*Q<=P*i else 0 for j in range(n)] for i in range(n)]
    # Arithmetic progressions, then the transitivity constraints.
    for i in range(n):
        for h in range(1,(N-i)//3+1):
            a,b,c=pairs[i][i+h],pairs[i+h][i+2*h],pairs[i+2*h][i+3*h]
            yield tuple(-t for t in (a,b,c) if t)
            if a and b and c:
                yield (a,b,c)
    for i,j,k in combinations(range(n),3):
        a,b,c=pairs[i][j],pairs[j][k],pairs[i][k]
        if a and b:
            yield (a,b,-c) if c else (a,b)
        # If c is not fixed, both a,b are also free.
        if c:
            assert a and b
            yield (-a,-b,c)

def verify(lines,N,P,Q):
    if not __debug__:raise RuntimeError('Assertions are required')
    wanted=iter(map(int,next(lines).split()))
    index=next(wanted)
    clauses=[None]
    for k,rule in enumerate(axioms(N,P,Q)):
        if k==index:
            clauses.append(rule)
            index=next(wanted,None)
            if index is None:break
            assert index>k
    assert index is None
    original=len(clauses)-1
    resolutions=0
    for row in lines:
        ids=iter(map(int,row.split()))
        j=next(ids)
        assert 1<=j<len(clauses)
        current=set(clauses[j])
        for r in ids:
            assert 1<=r<len(clauses)
            other=clauses[r]
            pivots=[x for x in other if -x in current]
            assert len(pivots)==1
            x=pivots[0]
            current.update(other)
            current.remove(x)
            current.remove(-x)
            resolutions+=1
        clauses.append(tuple(current))
    assert clauses[-1]==()
    print('Window',N,'lag',P,'/',Q,original,'axioms,',len(clauses)-1-original,
          'chains,',resolutions,'binary resolutions. Empty clause verified.')

def bundle():
    import base64, hashlib, lzma
    folder=Path(__file__).resolve().parent/'chain350'
    data=b''.join(p.read_bytes() for p in sorted(folder.glob('part*.b64')))
    raw=lzma.decompress(base64.b64decode(data))
    assert hashlib.sha256(raw).hexdigest()=='4a36b124ef57834bef27afb3d259fd78abb8e866076621d9dce0ea9eabcc0c88'
    return raw

if __name__=='__main__':
    import sys,io
    if len(sys.argv)==1:
        verify(io.BytesIO(bundle()),300,7,2)
    elif len(sys.argv)==5:
        with open(sys.argv[1],encoding='ascii') as lines:
            verify(lines,*map(int,sys.argv[2:]))
    else:
        raise SystemExit('Run without arguments to verify the supplied certificate')
