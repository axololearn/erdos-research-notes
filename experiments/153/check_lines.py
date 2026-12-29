"""Comprueba las superficies de cocientes de notes/153/rectas.md.

No necesita convertir puntos proyectivos a enteros. Los cálculos se hacen
directamente por multiplicación en F_(q^4), con q primo impar pequeño.
"""
from collections import Counter
from itertools import combinations_with_replacement, product
from math import isqrt

if not __debug__:
    raise RuntimeError("Se requieren las aserciones de Python")


def run(q):
    sq = {j*j % q for j in range(q)}
    nu = min(set(range(1, q)) - sq)
    # Theta^2 = nu, gamma^2 = delta = h + k theta.
    h, k = next((h, k) for h, k in product(range(q), repeat=2)
                if (h*h-nu*k*k) % q not in sq)
    N = (h*h-nu*k*k) % q

    def normal(x):
        inv = pow(next(a for a in x if a % q), -1, q)
        return tuple(a*inv % q for a in x)

    def mul(x, y):
        a, b, c, d = x
        e, f, g, j = y
        p = c*g+nu*d*j
        r = c*j+d*g
        return normal((a*e+nu*b*f+h*p+nu*k*r,
                       a*f+b*e+h*r+k*p,
                       a*g+c*e+nu*(b*j+d*f), a*j+c*f+b*g+d*e))

    one = (1, 0, 0, 0)
    length = q**3+q**2+q+1

    def inverse(x):
        y = one
        a = x
        t = length-1
        while t:
            if t % 2:
                y = mul(a, y)
            t //= 2
            a = mul(a, a)
        assert mul(y, x) == one
        return y

    labels = range(1, q)
    lines = {a: [normal((s, t, a*s, -a*t))
                 for s, t in [(0, 1)]+[(1, j) for j in range(q)]] for a in labels}
    inverses = {x: inverse(x) for a in labels for x in lines[a]}
    assert len(inverses) == (q-1)*(q+1)
    for a in labels:
        triples = [mul(mul(x, y), z) for x, y, z in combinations_with_replacement(lines[a], 3)]
        assert len(triples) == len(set(triples))

    def ratios(a, b):
        return {mul(x, inverses[y]): (x, y) for x in lines[a] for y in lines[b]}

    intra = {a: ratios(a, a) for a in labels}
    for a in labels:
        assert len(intra[a]) == q*(q+1)+1
        del intra[a][one]

    tested = special = opposite = witnesses = 0
    for a in labels:
        for b in labels:
            if a == b:
                continue
            ab, ba = ratios(a, b), ratios(b, a)
            assert ab.keys() == ba.keys() and one not in ab
            if (a+b) % q == 0:
                opposite += 1
                assert all(mul((0, 1, 0, 0), x) in lines[b] for x in lines[a])
                continue
            assert len(ab) == (q+1)**2
            assert not (intra[a].keys() & intra[b].keys())
            common = ab.keys() & intra[a].keys()
            if (N*a*a*a*b-1) % q == 0:
                special += 1
                assert not common and (N*b*b*b*a-1) % q
                continue
            tested += 1
            witnesses += len(common)
            assert abs(len(common)-q-1) <= isqrt(4*q)
            for relation in (ab, ba, intra[a]):
                for node in (0, 1):
                    cnt = Counter(relation[x][node] for x in common)
                    assert max(cnt.values()) <= 2
    return tested, special, opposite, witnesses


total = [0]*4
for q in (3, 5, 7, 11, 13, 17, 19, 23, 29, 31):
    data = run(q)
    total = [x+y for x, y in zip(total, data)]
    print(q, *data)
print("total", *total)
