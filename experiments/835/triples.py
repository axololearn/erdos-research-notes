"""Triple orbits and the Cayley 2 x 2 x 2 invariant."""
from math import comb, factorial
from itertools import product, permutations
from collections import defaultdict, Counter
from sys import argv


def delta():
    terms = {}
    for i in range(4):
        for j in range(i+1):
            exp = tuple((x in (i, 7-i))+(x in (j, 7-j)) for x in range(8))
            terms[exp] = -2 if i != j else 1
    for s in (0, 1):
        terms[tuple(int(x.bit_count()%2 == s) for x in range(8))] = 4
    return terms


def power(r):
    result = {(0,)*8:1}
    for _ in range(r):
        temp = defaultdict(int)
        for a,x in result.items():
            for b,y in delta().items():
                temp[tuple(c+d for c,d in zip(a,b))] += x*y
        result = dict(temp)
    return result


def patterns(k):
    # Complementary counts differ by a common signed shift h.
    for h in range(-k//2, k//2+1):
        t = k-2*abs(h)
        for x,y in product(range(t+1), repeat=2):
            for z in range(t+1-x-y):
                n = [x,y,z,t-x-y-z]
                yield tuple((n+n[::-1])[i]+max(0, h*(-1)**i.bit_count()) for i in range(8))


def formula(k, v, coeff, colors):
    p = k+1
    den = 1
    for a in v:
        den *= factorial(a)
    base = factorial(2*k)//den
    total = base
    for i,j in [(0,1),(1,2),(2,0)]:
        s = sum(v[n] for n in range(8) if n>>i & 1 and not n>>j & 1)
        c = comb(k,s)
        assert base % c == 0
        total += base//c * (-1)**s * (p*(colors[i]==colors[j])-1)
    mu = {1:k*(k-1),2:1-k,3:2}[len(set(colors))]
    total += comb(2*k,k) * mu * coeff
    return divmod(total,p**3)


def orbit(v, colors):
    # How many distinct tuples in this local category are necessarily joined
    # by permuting equal labels and taking complements?
    words = {tuple((v[i]>0 and bool(i>>j & 1)) for i in range(8)) for j in range(3)}
    if len(words) != 3 or any(tuple((v[i]>0 and not w[i]) for i in range(8)) in words for w in words):
        return 1
    count = 0
    for perm in permutations(range(3)):
        if tuple(colors[i] for i in perm) != colors:
            continue
        moved = [sum(((x>>i)&1)<<j for j,i in enumerate(perm)) for x in range(8)]
        for flip in range(8):
            if all(v[x] == v[moved[x]^flip] for x in range(8)):
                count += 1
    return count


def test(k):
    poly = power(k//2)
    counts = Counter()
    seen = 0
    for v in patterns(k):
        seen += 1
        assert v in poly, v
        for colors in ((0,0,0),(0,0,1),(0,1,2)):
            value,rem = formula(k,v,poly[v],colors)
            if rem or value < 0:
                counts['failed'] += 1
                if counts['failed']==1:print('FAIL',k,v,colors,value,rem)
            if value % orbit(v,colors):
                counts['orbits'] += 1
                if counts['orbits']==1:print('ORBIT',k,v,colors,value)
            if value == 0:counts['zero'] += 1
    print(k,seen,len(poly),dict(counts),flush=True)


if __name__=='__main__':
    for k in map(int,argv[1:]):
        test(k)
