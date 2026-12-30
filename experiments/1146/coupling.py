"""Check conditional laws on paths with overlapping intervals. Standard library."""
from itertools import product
from random import Random


def signed(k):
    q = 1 << k
    s = {0}
    for j in range(k+1):
        v = 1 << j
        while v <= q:
            s.update((v, -v))
            v *= 3
    return sorted(s, key=lambda h: (abs(h), h))


def prepare(k):
    q = 1 << k
    G = signed(k)
    A, H = {}, {}
    for i in range(k):
        for r in range(1, k-i+1):
            exact = {}
            for h in G:
                if not h % (1 << i):
                    exact.setdefault((h >> i) % (1 << r), h)
            if len(exact) == 1 << r:
                A[i, r] = [exact[s] for s in range(1 << r)]
            if r == 1 or k-i >= 1 << r:
                assert (i, r) in A
            H[i, r] = [min(G, key=lambda h: abs(h - (s << i)))
                       for s in range(1 << r)]
    return A, H


def check(k, J, x, path, A, H):
    # Cut after J bits. Exact representatives below and approximate above.
    q, m = 1 << k, 1 << J
    seen, low, high = 0, [], []
    for i, r in path:
        mask = ((1 << r)-1) << i
        new = mask & ~seen
        seen |= mask
        if i < J:
            assert i+r <= J
            low.append((new, i, A[i, r]))
        else:
            high.append((new, i, H[i, r]))
    high.sort(key=lambda e: e[1])
    # Each bit of z supplies the free bit of x or its first independent coin.
    words = [(x & seen) | (z & ~seen) for z in range(q)]
    for mask, i, a in low:
        for z in range(q):
            words[z] += a[(z & mask) >> i]
    wrap = sum((w >> J) != (((x & seen) | (z & ~seen)) >> J)
               for z, w in enumerate(words))
    if J == k:
        assert len({w % q for w in words}) == q
        return 0
    truncated = [(w % m)+(((x & seen) | (z & ~seen)) & ~(m-1))
                 for z, w in enumerate(words)]
    for mask, i, h in high:
        for z in range(q):
            add = h[(z & mask) >> i]
            words[z] += add
            truncated[z] += add

    def hist(ws):
        counts = [0] * q
        for w in ws:
            counts[w % q] += 1
        return counts

    def dist(c, d):
        # q times total variation
        return sum(max(u-v, 0) for u, v in zip(c, d))

    a, b = hist(words), hist(truncated)
    assert dist(a, b) <= wrap
    bound = wrap
    for mask, i, h in high:
        err = max(abs(h[s]-(s << i)) for s in range(len(h)))
        for z in range(q):
            v = z & mask
            truncated[z] += v - h[v >> i]
        c = hist(truncated)
        assert dist(b, c) <= err * (q >> i)
        bound += err * (q >> i)
        b = c
    assert b == [1]*q and dist(a, b) <= bound
    return dist(a, b)


def run():
    rng = Random(114605)
    for k in range(1, 12):
        q = 1 << k
        A, H = prepare(k)
        n = worst = 0
        for J in range(k+1):
            pool = sorted([p for p in A if sum(p) <= J] +
                          [p for p in H if p[0] >= J])
            if k <= 4:
                paths = product(pool, repeat=3)
                tests = ((x, path) for path in paths for x in range(q))
            else:
                tests = ((rng.randrange(q), rng.choices(pool, k=rng.randrange(9)))
                         for _ in range(20))
            for x, path in tests:
                worst = max(worst, check(k, J, x, path, A, H))
                n += 1
        print(k, n, worst, q)


if __name__ == "__main__":
    run()
