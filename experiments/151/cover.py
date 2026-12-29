"""Replay the support proof at order 53. No archived projection is read."""
from pathlib import Path
import subprocess
import sys
import tempfile
from collections import Counter
from roles import A, shapes, rows, roles, show, base, read, bounds

def main():
    if not __debug__:raise RuntimeError('Run Python with assertions')
    root=Path(__file__).resolve().parent
    geng=Path(sys.argv[1]).resolve()
    with tempfile.TemporaryDirectory() as tmp:
        work=Path(tmp)
        with open(work/'bg.g6','wb') as f:
            for n in range(5,9):
                subprocess.run([str(geng),'-qkD5',str(n)],stdout=f,check=True)
        subprocess.run(['c++','-O3','-std=c++17',str(root/'fast6.cpp'),'-o',str(work/'cost')],check=True)
        labels=shapes()
        with open(work/'bg.g6','rb') as src,open(work/'result.txt','wb') as f:
            subprocess.run([str(work/'cost'),*labels],stdin=src,stdout=f,check=True)
        D=read(work/'result.txt')
    assert sorted(D)==labels
    print('local patterns',len(labels),'states',sum(map(len,D.values())))
    counts=Counter()
    gaps={}
    total=0
    for z,S,d in rows():
        total+=1
        a=sum(max(0,5-sum(bool(m&i) for m in S))*(1+di) for i,di in zip(A,d))
        if base(z,S,d)<a:continue
        counts[z]+=1
        slack=bounds(z,S,d,D)
        assert slack<0,(z,S,d,slack)
        gaps[z]=max(gaps.get(z,-99999),slack)
        if slack>=-10:print('close',z,show(S),d,slack)
    print('profiles',total,'after activity bound',sum(counts.values()))
    for z in [23,24,25]:
        print('z',z,'profiles',counts[z],'max slack',gaps[z])
    assert total==112 and counts=={23:4,24:19,25:64}
    assert gaps=={23:-4,24:-2,25:-6}

if __name__=='__main__':main()
