"""Mini-game of disjoint red edges and isolated four-vertex components."""
from itertools import combinations
import sys
def eligible(R,B,t):
    marked=set().union(*B)
    if all(set(e)<=marked for e in R):return False
    groups=[]
    for f,g in combinations(R,2):
        s=set(f+g)
        H=[e for e in B if s.intersection(e)]
        if len(H)==2 and all(s.issuperset(e) and set(f).intersection(e) and set(g).intersection(e) for e in H):
            groups.append(s)
    for pick in combinations(groups,t):
        X=set().union(*pick)
        for a in set().union(*R)-marked:
            W=X|{a}
            red=[i for i,e in enumerate(R) if not W.intersection(e)]
            blue=[i for i,e in enumerate(B) if not W.intersection(e)]
            if len(blue)==len(red)+1 and all(blue[j]<x<=blue[j+1] for j,x in enumerate(red)):
                return True
    return False
def actions(R,B,red):
    matched=set().union(*R)
    X=matched.union(*B)
    i=len(X)
    S=(X-matched) if red else X
    if red:
        for j in sorted(S):yield (j,i)
        yield (i,i+1)
    for a,b in combinations(sorted(S),2):
        if (a,b) not in R and (a,b) not in B:yield (a,b)
    if not red:
        for j in sorted(S):yield (j,i)
        yield (i,i+1)
def run(t,K):
    limit=K+2*t
    def search(R,B):
        red=len(R)==len(B)
        if red:
            if len(R)>=2*t+1 and eligible(R,B,t):return True
            if len(R)>=limit:return False
        for e in actions(R,B,red):
            if red:
                if not search(R+(e,), B):return False
            else:
                if search(R, B+(e,)):return True
        return red
    print(t,K,search((),()),flush=True)
if __name__=='__main__':
    if len(sys.argv)>1:
        run(*map(int,sys.argv[1:]))
    else:
        for steps in (1,2):
            run(1,steps)
