"""Exact small checks for doble-regularidad.md. Python 3.10+, assertions enabled."""
from itertools import combinations
from math import comb
if not __debug__:
    raise RuntimeError("Run without -O")

def balanced(l):
    return [sum(1 << i for i in pos) for pos in combinations(range(l), l // 2)]

def layers(p):
    l = 4 * p
    A, B = balanced(l), balanced(l + 2)
    X = [x | (y << l) for x in A for y in B]
    return X, [x ^ (1 << l) for x in X]

def check_parity(p):
    X, Y = layers(p)
    Y = set(Y)
    l = 4*p
    full = (1 << (2*l + 2)) - 1
    total = 0
    for x in X:
        n = 0
        for j in range(l + 1, 2*l + 2):
            if ((x >> j) ^ (x >> l)) & 1:
                assert full ^ x ^ (1 << j) in Y
                n += 1
        assert n == 2*p + 1
        total += n
    # Independent rank argument only uses the following forbidden distances.
    if p == 2:
        A = balanced(l)
        for x in A:
            for y in A:
                if (x ^ y) & 1 == 0 and x != y:
                    assert (((x ^ y).bit_count() // 2) % p == 0) == ((x ^ y).bit_count() == 2*p)
    print("parity", p, len(X), total)

def graph(r):
    # p=1 here only tests the graph identities. It is not a prime.
    p = 1
    l = 4*p
    full = (1 << (2*l + 2)) - 1
    X, Y = layers(p)
    X, Y = ([z for z in layer if z < (full ^ z)] for layer in (X, Y))
    w = len(X)
    assert w == len(Y)
    def compatible(x, y):
        d = x ^ y
        return (d & ((1 << l)-1)).bit_count() == l//2 and (d >> l).bit_count() == l//2 + 1
    compat = [[j for j, y in enumerate(Y) if compatible(x, y)] for x in X]
    D = len(compat[0])
    assert all(len(row) == D for row in compat)
    assert all(sum(j in row for row in compat) == D for j in range(w))
    assert D <= w//2
    b = r//w
    h = D*b//4
    m, f = r+h, r-h
    s, q = (m+w-1)//w, (b+3)//4+1
    A = [X[i%w] for i in range(m)] + [1 << l]*f
    B = [Y[i%w] for i in range(m)] + [0]*f
    H = []
    reserve = []
    for i in range(m):
        for t in compat[i%w]:
            for j in range(t, m, w):
                if (j//w-i//w) % s < q:
                    H.append((i,j))
                else:
                    reserve.append((i,j))
    assert len(H) <= 2*r*h <= len(H) + len(reserve)
    H.extend(reserve[:2*r*h-len(H)])
    for side in (0, 1):
        deg = [0]*m
        for pair in H:
            if max(pair) < m:
                deg[pair[side]] += 1
        z = 0
        for i, degree in enumerate(deg):
            assert h <= degree <= r
            for _ in range(r-degree):
                H.append((m+z%f, i) if side else (i, m+z%f))
                z += 1
        assert z == f*r
    assert len(H) == 2*r*r
    # For each pair vertex use bitsets on the other two parts,
    # keeping all coordinates for the third part explicitly.
    u2 = r % 2 or 2
    u1 = (r-3*u2)//2
    masks = []
    for v in A+B:
        s = 0
        off = 0
        for j in range(2*l+2):
            u = u1 if j < l else u2
            s |= ((1 << u)-1) << (off + u*((v >> j)&1))
            off += 2*u
        assert off == 4*r and s.bit_count() == 2*r
        masks.append(s)
    G = [0]*(4*r)
    all_bits = (1 << (4*r)) - 1
    assert len(set(H)) == len(H)
    for i,j in H:
        assert compatible(A[i], B[j])
        assert (masks[i] & masks[2*r+j]).bit_count() == r
        assert (masks[i] & (all_bits ^ masks[2*r+j])).bit_count() == r
        G[i] |= 1 << j
        G[2*r+j] |= 1 << i
    assert all(t.bit_count() == r for t in G)
    # One member of each adjacent pair agrees with either prescribed bit.
    print("graph", r, "W", 2*w, "D", D, "vertices", 12*r,
          "edges", 24*r*r, "degree", 4*r, "triangles", 8*r**3)

if __name__ == "__main__":
    check_parity(1)
    check_parity(2)
    graph(481)
    graph(482)
