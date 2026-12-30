"""Can consecutive triples cover every non-free even? Exploratory floating LP.
For each odd z a convex combination of cliques {z-d,z,z+d}, d|z, d odd >= t.
Each such clique meets an independent set at most once. Infeasibility of this
restricted certificate does not refute the desired matching bound.
"""
import math
import sys
from collections import defaultdict

def instance(t,n,mode):
    edges = defaultdict(list)
    even = set()
    for d in range(1 + 2*(t//2),n//2+1,2):
        for z in range(d,n+1,2*d):
            ys = [y for y in (z-d,z+d) if 0 < y <= n]
            even.update(ys)
            if mode == "prime":
                a = next((u for u in range(3,math.isqrt(d)+1,2) if d%u==0),d)
                rest = d
                while rest%a==0:
                    rest //= a
                if rest!=1:
                    ys = [y for y in ys if y&-y == y//d]
            elif mode == "dyadic":
                ys = [y for y in ys if y&-y == y//d]
            if ys:
                edges[z].append(tuple(ys))
    return edges, even

def lp(t,n,mode="all",show=True):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    groups,ev = instance(t,n,mode)
    odd = sorted(groups)
    candidates = sorted(ev)
    yi = {v:i for i,v in enumerate(candidates)}
    r,c,w = [],[],[]
    j = 0
    for i,z in enumerate(odd):
        for ys in groups[z]:
            r.append(i)
            c.append(j)
            w.append(1.)
            for y in ys:
                r.append(len(odd)+yi[y])
                c.append(j)
                w.append(-1.)
            j+=1
    # Add one unit penalty per uncovered center
    for i in range(len(candidates)):
        r.append(len(odd)+i)
        c.append(j+i)
        w.append(-1.)
    A = coo_matrix((w,(r,c)),shape=(len(odd)+len(ev), j+len(ev))).tocsr()
    out = linprog(np.r_[np.zeros(j),np.ones(len(ev))],A_ub=A,
                  b_ub=np.r_[np.ones(len(odd)),-np.ones(len(ev))],method="highs")
    assert out.success
    vec = -out.ineqlin.marginals[len(odd):]
    pos = [(y,round(float(v),4)) for y,v in zip(candidates,vec) if v>1e-6]
    if show:
        print(mode,t,n,len(ev),round(out.fun,6),len(pos),pos[:10],flush=True)
    return float(out.fun),pos

if __name__=="__main__":
    print("scheme t N centers total_uncovered support sample")
    for n in [240,720,2000,5000,10000,20000]:
        for mode in ("dyadic","prime","all"):
            lp(2,n,mode)
    for t in [3,5,8,12,20,49,100]:
        lp(t,10000)
