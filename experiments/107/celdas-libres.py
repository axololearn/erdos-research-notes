"""Any block of up to sixteen labels separated from all outside pairs."""
from grupos import area
from clones import formula
from itertools import combinations
from pathlib import Path
from collections import Counter
import sys


def blocks(P,lim):
    n=len(P)
    sep={}
    for a,b in combinations(range(n),2):
        sep[a,b]=[(i,j) for i,j in combinations(range(n),2)
            if area(P[i],P[j],P[a])*area(P[i],P[j],P[b])<0]
    seen=set()
    def dfs(A):
        A=frozenset(A)
        if A in seen:return
        seen.add(A)
        for a,b in combinations(sorted(A),2):
            for i,j in sep[a,b]:
                if i not in A and j not in A:
                    if len(A)<lim:
                        yield from dfs(A|{i})
                        yield from dfs(A|{j})
                    return
        yield A
        if len(A)<lim:
            for k in range(n):
                if k not in A:yield from dfs(A|{k})
    for pair in combinations(range(n),2):
        yield from dfs(pair)


if __name__=="__main__":
    assert __debug__
    root=Path(sys.argv[1])
    lim=int(sys.argv[2])
    assert 2<=lim<=16
    low=int(sys.argv[3])
    tests=0
    for file in sorted(Path(f) for f in sys.argv[4:]):
        P=[tuple(map(int,s.split())) for s in file.read_text().splitlines()]
        assert len(P)==32
        tally=Counter()
        for A in blocks(P,lim):
            h=len(A)
            tally[h]+=1
            if h<low:continue
            Q=[p for i,p in enumerate(P) if i not in A]+[P[min(A)]]
            label=root/(file.stem+"-"+"-".join(map(str,sorted(A)))+".cnf")
            count,E=formula(Q,h)
            with open(label,"w") as f:
                print("p cnf",count,len(E),file=f)
                for row in E:print(*row,0,file=f)
            print(label,flush=True)
        print(file,tally,file=sys.stderr,flush=True)
        tests+=sum(tally.values())
    print(tests,file=sys.stderr)
