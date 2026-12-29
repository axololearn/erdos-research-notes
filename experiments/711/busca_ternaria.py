"""Prueba de pesos para obstrucciones en una ventana con exactamente tres capas."""
from collections import Counter, defaultdict
from itertools import product
from random import Random
from ternaria import primes,witness,certify

if not __debug__:
    raise RuntimeError('Se necesitan las aserciones')


def choices(weights):
    arr=[(0,0)]
    for g in weights:
        h=abs(g)
        arr=[(u+a,v+b) for u,v in arr for a,b in ((0,h),(h,0),(0,0) if g>0 else (h,h))]
    return arr


def solve(n,base,w,tab):
    pool=defaultdict(list)
    for u,v in choices(w):
        if v>n-base or u>=n//2:
            continue
        p=base+v-u
        if p<=n//2 or not tab[p] or 2*u>=p or 2*u+3*p<2*n+1:
            continue
        pool[p].append((2*u,2*u+p,2*u+2*p))
    if len(pool)<13:return {}
    counts=Counter(x for arr in pool.values() for row in arr for x in row)
    slim={p:max(arr,key=lambda y:tuple(sorted(counts[x] for x in y))) for p,arr in pool.items()}
    return witness(dict(sorted(slim.items())))


def search(iters):
    rng=Random(711)
    n=919
    tab=primes(n)
    answer=None
    for step in range(iters):
        base=rng.randrange((3*n//5)|1,(4*n//5)|1,2)
        d=rng.choice([4,5,5,5,6])
        if d==4:
            w=[6,18,54,162]
        elif d==5:
            w=[2,6,18,54,162]
        else:
            w=[2,6,18,54,98,162]
        if step%3:
            w=[max(2,t+rng.randrange(-t//6,t//6+1)*2) for t in w]
        w=[t*rng.choice([-1,1]) for t in w]
        group=solve(n,base,w,tab)
        if group:
            test=certify(group)
            if test[0]<n or answer is None or (test[0]==n and test[1]>answer[0][1]):
                n=test[0]
                answer=(test,base,w)
                print(step,answer,flush=True)
    return answer


if __name__=='__main__':
    search(30000)
