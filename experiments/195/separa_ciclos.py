"""Look for a periodic completion ruled out by three parity blocks."""
import sys
from itertools import permutations
sys.path.insert(0,'..')
from order195 import constraints
from pasos_ciclicos import residues,feasible
def chain(P):
    fail,edges=constraints(P)
    if fail:return
    odd=[(x,y) for x,y in edges if (x-y)%2]
    for a,b in odd:
        for x,c in odd:
            if x!=b:continue
            for y,d in odd:
                if y!=c or len({a,b,c,d})<4:continue
                return a,b,c,d
if __name__=='__main__':
    for n in range(4,14):
        count=0
        for k in range(3,min(n+1,8)):
            for P in permutations(range(n),k):
                if not (0 in P and n-1 in P and P.index(0)<P.index(n-1)):continue
                w=chain(P)
                if not w:continue
                count+=1
                for m in range(n,26):
                    g=residues(m)
                    r=g.prefix(P,timeout=.3)
                    if isinstance(r,list) and feasible(g,P,r):
                        print('witness',P,w,m,r,constraints(P));raise SystemExit
        print(n,count,flush=True)
