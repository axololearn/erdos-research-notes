"""Small exact controls of the pair identities in quintos §§4 and 6."""
from fractions import Fraction as F
from itertools import combinations, product
from random import Random

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def dist(x,y):
    return sum((a-b)**2 for a,b in zip(x,y))

def mean(vectors):
    return tuple(F(sum(coordinate),len(vectors)) for coordinate in zip(*vectors))

def volume_pairs(x):
    return sum(dist(a,b) for a,b in combinations(x,2))

def signs(x):
    assert len(x)%2==0
    s=len(x)//2
    ds=[tuple(b-a for a,b in zip(x[i],x[s+i])) for i in range(s)]
    total=sum(dot(d,d) for d in ds)
    acc=0
    for eps in product((-1,1),repeat=s):
        y=tuple(dot(eps,c) for c in zip(*ds))
        acc+=dot(y,y)
    assert acc==2**s*total

def example(q):
    # Isolated column test before multiplication by the positive radii.
    rand=Random(312*q)
    vectors=[tuple((i//q**j)%q for j in range(5)) for i in rand.sample(range(q**5),150)]
    supports=[{(t,sum(c*t**j for j,c in enumerate(v))%q) for t in range(q)} for v in vectors]
    assert all(len(u)==q for u in supports)
    peak=max(len(u & v) for u,v in combinations(supports,2))
    assert peak<=4
    return peak

if __name__=="__main__":
    rng=Random(312)
    for i in range(144):
        x=[[rng.randrange(-8,9) for _ in range(8)] for _ in range(2+2*(i%8))]
        center=mean(x)
        assert len(x)*sum(dist(y,center) for y in x)==volume_pairs(x)
        signs(x)
    print("polarization and centroids: 144 tests")
    for q in [5,7,11,41,97]:
        print("prime",q,"max intersection",example(q))
