"""Check the rows left over after running ratios.cpp on all order <=18 cores."""
from pathlib import Path
import sys

def read_rows(path):
    with path.open() as file:
        for r,line in enumerate(file,1):
            n,*g=map(int,line.split())
            assert 2<=n<=18 and n==len(g)
            yield r,n,g

def check(rows,report,diagnostics):
    failed={}
    for line in diagnostics.read_text().splitlines():
        label,r,n,d,c=line.split()
        assert label in ('retry','failed')
        if label=='failed':
            assert int(r) not in failed
            failed[int(r)]=int(n)
    last=report.read_text().splitlines()[-1].split()
    assert last[::2]==['read','failures','maxdepth','maxnodes']
    assert int(last[3])==len(failed)
    known=[159744,9476,18946,18704,9736,83008,43040,253952,229386,
           229396,135218,135244,101377,211,173,5056,5024,3969]
    parts=[[0,5,7,8,9,11],[1,4,6,12,14,17],[2,3,10,13,15,16]]
    assert sorted(sum(parts,[]))==list(range(18))
    for part in parts:
        assert all(not (known[i]>>j & 1) for i in part for j in part)
    for r,n,g in read_rows(rows):
        if r in failed:
            assert n==failed.pop(r)==18 and g==known
            print('covered by three colours:',r)
    assert r==int(last[1])==257834 and not failed
    print('checked rows',r)
if __name__=='__main__':
    check(*(Path(x) for x in sys.argv[1:]))
