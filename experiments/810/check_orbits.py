"""Verify orbit witnesses by expanding every edge and checking all row pairs."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

if not __debug__:
    raise SystemExit("Use Python without -O")
root = Path(__file__).parent
for name, sizes in (("cyclic",range(3,30)),("binary",(4,8,16))):
    seen = []
    print(name, "order degree complete_rectangles graph_energy")
    for line in (root / (name+".txt")).read_text().splitlines():
        meta, ds, xs = line.split("|")
        m, deg, ok, _, _ = meta.split()
        n, k = int(m), int(deg)
        seen.append(n)
        assert ok=="YES"
        assert name=="cyclic" or n&(n-1)==0
        D=list(map(int,ds.split()))
        X=list(map(int,xs.split()))
        assert len(set(D))==len(D)==k==len(set(X))==len(X)
        assert min(D+X)>=0 and max(D+X)<n and 2*k>=n
        def plus(a,b):
            return (a+b)%n if name=="cyclic" else a^b
        def minus(a,b):
            return (a-b)%n if name=="cyclic" else a^b
        matrix=[{} for i in range(n)]
        for c in range(n):
            for d,x in zip(D,X):
                i=plus(c,x)
                j=plus(i,d)
                assert j not in matrix[i]
                matrix[i][j]=c
        assert all(len(r)==len(set(r.values()))==k for r in matrix)
        for j in range(n):
            vals=[r[j] for r in matrix if j in r]
            assert len(vals)==len(set(vals))==k
        t=0
        for left,right in combinations(matrix,2):
            common=left.keys() & right.keys()
            for a,b in combinations(common,2):
                assert len({left[a],left[b],right[a],right[b]})==4
                t+=1
        diffs=Counter((minus(d,e),minus(x,y)) for d,x in zip(D,X) for e,y in zip(D,X))
        print(n,k,t,sum(v*v for v in diffs.values()))
    assert seen==list(sizes)
