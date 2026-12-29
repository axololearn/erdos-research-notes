"""Independent finite checks of the parity arguments. Python 3.10+ without -O."""
from itertools import combinations_with_replacement, combinations, product
from functools import reduce
from operator import xor
from collections import Counter
from random import Random


def total(seq):
    return reduce(xor, seq, 0)


def span(x):
    result = {0}
    for v in x:
        result |= {w ^ v for w in result}
    return result


def perfect(x, n, E):
    """Existence of n pairs of positions with linearly independent sums."""
    if not n:
        return True
    for i in range(len(x)-2*n+1):
        for j in range(i+1,len(x)):
            v = x[i] ^ x[j]
            if v not in E and perfect(x[i+1:j]+x[j+1:],n-1,E|{u^v for u in E}):
                return True
    return False


def check_pair_lemma():
    for d in range(4):
        k = 0
        for n in range(2*d+1,2*d+4):
            for x in combinations_with_replacement(range(1<<d),n):
                if len(span(a^x[0] for a in x)) != 1<<d:
                    continue
                assert perfect(x,d,{0})
                for size in range(d, n-d+1):
                    assert len({total(part) for part in combinations(x,size)}) == 1<<d
                k += 1
        print("difference dimension",d,"spanning multisets checked",k)


def check_short():
    for m in range(1,5):
        n = 3*m+1
        k = 0
        for x in combinations_with_replacement(range(1,1<<m,2),n):
            S = span(x)
            if len(S) != 1<<m:
                continue
            ways={(0,0)}
            for a in x:
                ways |= {(l+1,b^a) for l,b in ways if l<m+2}
            for s in S:
                assert {l%4 for l,b in ways if b==s} == {s%2,2+s%2}
            k += 1
        print("augmented rank",m,"short representatives verified",k)


def pack(M, sizes, ea, ec):
    caps = [M-ea,M+ea,M,M,M-ec,M+ec]
    for a in sizes:
        i = next(i for i,c in enumerate(caps) if c>=a)
        caps[i] -= a
    return min(caps)


def partitions(maxval,budget):
    yield ()
    for a in range(1,min(maxval,budget)+1):
        for suffix in partitions(a,budget-a):
            yield (a,)+suffix


def check_pack():
    count = 0
    for M in range(1,10):
        for parts in partitions(M,3*M-3):
            for a,c in product(range(M+1),repeat=2):
                assert pack(M,parts,a/2,c/2)>=0
                count += 1
    print("small packing checks",count)


def bit(a,c):
    return (a & c).bit_count()%2


def audit_labels(k,r,d,j,h,p,v):
    t = (3*k+6)//4
    n = k+t+j
    X = [0,(k+v)//4,(k+v)//4,(k+2*p-v)//4,(k-2*p-v)//4]
    X.extend(X[1:4])
    X[0] = n-h-sum(X)
    assert min(X)>=0
    assert [sum(X[c] for c in range(8) if bit(a,c)) for a in range(1,8)] == [k+p,k+p,k+v]+[k]*4
    for i in [1,2,3,5,6,7]:
        X[i] -= r-d+1
    # Reserve the exact half-load before packing deviations, in doubled units.
    Y = [2*x for x in X]
    for c in [3,7]:
        Y[c] -= p
    for c in [1,5]:
        Y[c] -= v
    ell=max(0,(v-6)//4)
    pairs = []
    for e,first,m in [(2,0,2*ell),(2,1,d-2*ell),(1,2,d),(7,2,d)]:
        assert m>=0
        side = 1 if e == 1 else 0
        for i in range(m):
            a = first ^ (4*((i+side)%2))
            b = a^e
            Y[a] -= 2
            Y[b] -= 2
            pairs.append((a,b))
    assert min(Y)>=0
    assert Counter(a^b for a,b in pairs) == Counter({1:d,2:d,7:d})


def check_labels():
    rng = Random(880023)
    trials = 0
    for _ in range(12000):
        r = rng.randrange(120)
        d = rng.choice([r,rng.randrange(r+1)])
        k = 4*r+13+rng.randrange(5)
        j = rng.randrange(240)
        t = (3*k+6)//4
        h = rng.randrange(min(j,r-d)+1)
        v_max = min(j-h+3,d+3)
        ok = [v for v in range(v_max+1) if (k+v)%4==0]
        if not ok:
            continue
        v=max(ok)
        limit=min(d+1,v,j-h+1)
        p=limit-((limit-k)%2)
        if p<0:
            continue
        assert t>=r+4
        audit_labels(k,r,d,j,h,p,v)
        trials += 1
    print("deterministic label trials",trials)
    assert 67**67 < 2**15 * 65**65 and 234**25<2**198
    assert len(span([1,2,7]))==8
    assert all(any(not (bit(a,c) or bit(a,b)) for a in range(1,8)) for b,c in product(range(8),repeat=2))


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Assertions required")
    check_pair_lemma()
    check_short()
    check_pack()
    check_labels()
