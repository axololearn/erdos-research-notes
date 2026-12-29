"""Exact upper bound on BFS contacts and monochromatic boundary slots."""
from fractions import Fraction as Q
from functools import cache

t = Q(27, 50)
SCALE = 50**21


def admissible(d):
    return d >= 17 and (d & (d - 1)) != 0 and 3*d < 2 << d.bit_length()


def weight(d):
    return t**((d-1)//2) + t**(d//2)


def count(d):
    """Single length, h common initial bits in the two branches combined."""
    u = [1]*(d+4)
    allowed = []
    for h in range(d-2, 1, -1):
        if not admissible(2*(d-h)):
            u[h] = u[h+1]
            continue
        limit = d
        for i in reversed(allowed):
            if any(j <= i and admissible(3*d-2*(i+j-h)) for j in allowed):
                limit = i
                break
        thin = u[limit] if limit < d else 0
        u[h] = min(2*u[h+1], max(2*u[h+2], u[h+2]+3*thin))
        allowed.append(h)
    return u[2]


def depths(a, b, maximum):
    return range(a+1, maximum+1) if a == b else [min(a, b)]


@cache
def compatible(p, m, n, i, j, u, v):
    if (i, j) == (u, v):
        return True
    cap = min(m, n)//2
    for x in depths(i, u, cap):
        for y in depths(j, v, cap):
            if not admissible(m+n-2*(x+y)):
                continue
            if (i-u)*(j-v) > 0:
                return True
            if admissible(p+m+n-2*(max(i, u, x)+max(j, v, y))):
                return True
    return False


@cache
def mixture(left, right, lengths, extra=0):
    """All cliques, no truncation or numerical pruning. Weights scaled by 50^21."""
    if not lengths:
        return 0
    p = extra or lengths[0]
    best = 0 if extra else mixture(left, right, lengths[1:])
    types = [(m, i, j) for m in lengths
             for i in range(left, min(p, m)//2+1)
             for j in range(right, min(p, m)//2+1)
             if admissible(p+m-2*(i+j))]
    prior = []
    for a, (m, i, j) in enumerate(types):
        prior.append(sum(1 << b for b, (n, u, v) in enumerate(types[:a])
                         if compatible(p, m, n, i, j, u, v)))
    groups = {}

    def visit(pool, value):
        nonlocal best
        best = max(best, value)
        while pool:
            a = pool.bit_length()-1
            pool ^= 1 << a
            m, i, j = types[a]
            before = groups.get((i, j), ())
            after = groups[i, j] = (m,)+before
            delta = mixture(i+1, j+1, after)-mixture(i+1, j+1, before)
            visit(pool & prior[a], value+delta)
            groups[i, j] = before

    price = 0 if extra else weight(p)*SCALE
    assert int(price) == price
    visit((1 << len(types))-1, int(price))
    return best


def main():
    ratio = Q(954, 1000)
    assert 8*t**4 < ratio**8
    tail = 24*ratio**513/(1-ratio)
    assert tail < Q(1, 10**6)
    bands = []
    for base in (32, 64, 128, 256):
        row = [count(d)*weight(d) for d in range(base+1, 4*base//3+1)]
        print('base', base, 'millionths', -(-sum(row)*10**6//1))
        bands.append(row)
    rest = tail+sum(map(sum, bands[1:]))
    for p in (0, *range(33, 43)):
        a = Q(mixture(1, 1, tuple(range(17, 22)), p), SCALE)
        bound = a+sum(bands[0][:max(0, p-32)])+rest
        print('pivot', p, 'upper millionths', -(-a*10**6//1), -(-bound*10**6//1))
        assert bound < Q(145, 1000) < 2-1/t

    def legal(r):
        return 1 << ((3*r+4).bit_length()-1) < 2*r+3

    q = Q(77, 100)
    assert 2*t*t < q*q
    total = sum(t**d * 2**sum(legal(2*i) for i in range(1, d+1))
                for d in range(1, 65) if legal(d))
    total += 2*q**65/(1-q)
    print('terminal upper millionths', -(-total*10**6//1))
    assert total < Q(9, 10)
    other = Q(3, 2)*sum(t**d * 2**sum(legal(2*i) for i in range(1, d+1))
                        for d in range(1, 65))+3*q**65/(1-q)
    print('other upper millionths', -(-other*10**6//1))
    assert other < Q(23, 10)


if __name__ == '__main__':
    main()
