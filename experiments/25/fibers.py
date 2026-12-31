"""Small exhaustive checks of compression with binary weights and prediction."""
from fractions import Fraction as F
from itertools import product
from math import lcm

def tilted():
    moduli=3,5,7,9
    M=lcm(*moduli)
    p=3,5,7
    mean=2*sum(F(1,i) for i in p)
    T=[sum(x%i<2 for i in p)<=mean for x in range(M)]
    zero=[tuple(i for i in p if x%i==0) for x in range(M)]
    f={z:F(sum(t for t,u in zip(T,zero) if z==u),zero.count(z)) for z in set(zero)}
    cost=[0]
    for c in sorted(f[z] for z in zero):
        cost.append(cost[-1]+c)
    n=0
    for a in product(*(range(-1,q) for q in moduli)):
        pairs=[(q,j) for q,j in zip(moduli,a) if j>=0]
        v=[sum(t and any((x-(0 if q%r==0 else j))%q==0 for q,j in pairs)
               for x,t in enumerate(T)) for r in [M,1]]
        size=sum(any(x%q==0 for q,j in pairs) for x in range(M))
        assert v[0]>=v[1]>=cost[size]
        n+=1
    return n

def fibers():
    # M=2; for q=6,10,30,15 the high parts are 3,5,15,15.
    # Enumerate every residue at all four moduli and either protected bit.
    moduli=6,10,30,15
    m=2
    def weights(ds):
        return sum(any(x%d==0 for d in ds) for x in range(15))
    masks={(q,j):sum(1<<x for x in range(j,30,q))
           for q in moduli for j in range(q)}
    cells=[sum(1<<x for x in range(y,30,2)) for y in range(m)]
    n=0
    for a in product(*(range(q) for q in moduli)):
        u=0
        for q,j in zip(moduli,a):
            u|=masks[q,j]
        for y in range(m):
            ds={q//2 for q,j in zip(moduli[:3],a[:3]) if j%2==y}
            ds.add(15)
            assert weights(ds)<=(u&cells[y]).bit_count()
            n+=1
    return n

if __name__=='__main__':
    print("weighted",tilted())
    print("fibers",fibers())
