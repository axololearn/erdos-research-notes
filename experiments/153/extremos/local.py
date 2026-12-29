from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / 'independent'))
from partition import D,ab,cd,data,partition
W=(40,26,8,-4,-6,-2)
def extra(k,alphas):
    return [w + sum(a*max(m-j,0) for m,a in alphas.items() if m<=k) for j,w in enumerate(W,1)]
def certify(k,alphas):
    weights=extra(k,alphas)
    def charge(history):
        return sum(w for i,w in enumerate(weights) if (history >> i)&1)
    a,b=ab(k)
    edges=[(x,((x<<g)+1)%64,5*g*g-charge(x<<(g-1))-a*g+b)
                 for x in range(1,64,2) for g in range(1,10)]
    pot = [0]*64
    for _ in range(64):
        for x,y,w in edges:
            pot[y] = min(pot[y],pot[x]+w)
    return all(w >= pot[y]-pot[x] for x,y,w in edges)
def choices(limit=64):
    alphas={5:1,6:4,7:3}
    for k in range(8,limit+1):
        w=[(W[j-1] if j<=6 else 0)+sum(a*max(m-j,0) for m,a in alphas.items()) for j in range(1,k)]
        alphas[k]=min((5*(k-g)*(k-g+1)-sum(w[g-1:]))//((k-g)*(k-g+1)//2) for g in range(1,k))
    return alphas

def strips(limit=64):
    A=choices(limit)
    return [(r,r-2*(r*(80)//200),m,A[m]) for r,m in partition()[1][::-1] if m in A and A[m]>0]

def problem(limit=64):
    mass,jumps=data()
    rectangles=strips(limit)
    mass-=4*sum(s*a for r,s,m,a in rectangles)
    return mass,jumps,rectangles

def grid(rectangles,density=300):
    X=[0]
    while X[-1]<D//2:X.append(min(D//2,X[-1]+max(1,X[-1]//density)))
    knots=[x for r,s,m,a in rectangles for x in (s,(r-s)//2,(r+s)//2)]
    return sorted(set(X+knots))
