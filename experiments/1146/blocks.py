"""Check both finite averaging steps, including offsets and exceptional carries."""
import random


def generators(k):
    q = 1 << k
    return sorted({0} | {2**a * 3**b for a in range(k + 1) for b in range(k + 1)
                         if 2**a * 3**b <= q})


def boundary(X, q, G):
    out = 0
    for h in G:
        out |= (X << h) | (X >> (q-h))
    return out & ((1 << q) - 1) & ~X


def plans(k, G, rng):
    for r in range(1, min(k, 6)):
        M = 1 << r
        for L in range(1, k-r+1):
            for lo in range(k-r-L+1):
                hi = lo + r + L
                A = ((1 << k)-1) ^ ((1 << hi)-(1 << lo))
                if k >= 5:
                    if rng.randrange(11):
                        continue
                    A &= rng.getrandbits(k)
                    # Bound the size of the sections table.
                    while A.bit_count() > 5:
                        A &= A-1
                while True:
                    for lower in (False, True):
                        i = lo + (L if lower else 0)
                        if not lower:
                            usable = {h >> i for h in G if h % (1 << i) == 0}
                            residues = {sgn*u % M for sgn in (-1, 1) for u in usable}
                            if len(residues) != M:
                                # The representative hypothesis fails at this size.
                                continue
                        cells = {}
                        for x in range(1 << k):
                            a = x & A
                            if a not in cells:
                                cells[a] = [0]*M
                            v = x >> i & (M-1)
                            cells[a][v] |= 1 << x
                        if lower:
                            # Translation on the L lower bits can wrap in a
                            # fraction at most err/2^i of each section.
                            err = max(min(abs(h-(s << i)) for h in G
                                          if h % (1 << lo) == 0)
                                      for s in range(M))
                            unit = 1 << i
                        else:
                            # Here we need signed representatives.
                            err = max(min(h for h in G
                                          if h % (1 << i) == 0 and
                                          (s == ((h >> i) % M) or
                                           s == (-(h >> i) % M)))
                                      for s in range(M))
                            unit = 1 << hi
                        groups = [(sum(c), c) for c in cells.values()]
                        yield lower, M, err, unit, groups
                    if k >= 5 or not A:
                        break
                    A = (A-1) & (((1 << k)-1) ^ ((1 << hi)-(1 << lo)))


def test(k):
    rng = random.Random(114600 + k)
    q = 1 << k
    G = generators(k)
    ps = list(plans(k, G, rng))
    samples = 1 << q if k <= 4 else 12
    for n in range(samples):
        if k <= 4:
            X = n
        elif n < 6:
            loc = rng.randrange(q)
            X = ((1 << (q//2))-1) << loc
            X = (X | (X >> q)) & ((1 << q)-1)
        else:
            X = rng.getrandbits(q)
        B = boundary(X, q, G)
        for lower, M, err, unit, groups in ps:
            delta = 0
            for a, cells in groups:
                total = (X & a).bit_count()
                change = sum(abs(M*(X & c).bit_count()-total) for c in cells)
                delta += change
                if not lower:
                    assert unit*change <= 2*M*(unit*(B & a).bit_count()
                                               + err*a.bit_count())
            if lower:
                assert unit*delta <= M*(4*unit*B.bit_count()+2*err*q)
    print('k', k, 'sets', samples, 'plans', len(ps), 'pairs', len(ps)*samples)


if __name__ == '__main__':
    for width in (2, 3, 4, 6, 8, 10, 12, 14):
        test(width)
    for width in (16, 20, 24, 32, 64, 128):
        G = generators(width)
        gap = 2**width-G[-2]
        size = 2**(width//2+1)
        assert gap >= size
        print('local obstruction', width, 'gap', gap, 'cylinder size', size)
