"""Ensayos enteros del equilibrio 2-ádico y del testigo con 46 primos."""

from itertools import product
from random import Random

if not __debug__:
    raise RuntimeError("Se necesitan las aserciones")


def multiply(f, g):
    z = {}
    for a, u in f.items():
        for b, v in g.items():
            z[a + b] = z.get(a + b, 0) + u * v
    return {a: u for a, u in z.items() if u}


def k_bound(b):
    # ceil(b - 2 log2 b) por enteros
    return 0 if b < 5 else b + 1 - (b * b).bit_length()


def order(x):
    return (x & -x).bit_length() - 1


def minimizers(f, q):
    weights = {}
    for i, c in f.items():
        binomial = i.bit_count() + (q - i).bit_count() - q.bit_count()
        weights[i] = 2 * (order(c) - binomial) + i
    least = min(weights.values())
    return [i for i, w in weights.items() if w == least]


def stress():
    rng = Random(711)
    total = 0
    loss = 0
    for m in (12, 19, 24, 31, 32, 37, 47, 64, 68, 79, 94, 120):
        # Producto de las formas s - t j en los m enteros consecutivos.
        g = {0: 1}
        for j in range(1, m + 1):
            g = multiply(g, {1: 1, 0: -j})
        b = m // 2
        k = k_bound(b)
        degrees = list(range(6))
        degrees += [(1 << r) + a for r in (8, 20, 128) for a in (-2, -1, 0, 1, 2)]
        for e in degrees:
            cases = [{0: 1}, {e: 1}]
            if e <= 5:
                for v in product((-1, 0, 1), repeat=e + 1):
                    if any(v):
                        cases.append(dict(enumerate(v)))
            else:
                for _ in range(10):
                    a = rng.randrange(e)
                    cases.append({j: rng.choice((-1, 1)) * (1 << rng.randrange(400))
                                  for j in (0, 1, a, a + 1, e - 1, e)})
            for h in cases:
                q = m + e
                f = multiply(g, h)
                for i in minimizers(f, q):
                    assert k <= i <= q - k, (m, e, i, k)
                    loss = max(loss, b - min(i, q - i))
                total += 1
    print("Formas", total, "pérdida máxima observada respecto de B", loss)


def rank(rows, prime=1000003):
    pivots = {}
    for a in rows:
        while True:
            i = next((i for i, x in enumerate(a) if x % prime), None)
            if i is None:
                break
            if i in pivots:
                a = [(x - a[i] * y) % prime for x, y in zip(a, pivots[i])]
            else:
                inv = pow(a[i], -1, prime)
                pivots[i] = [x * inv % prime for x in a]
                break
    return len(pivots)


def curve_test(points):
    for d in range(1, 30):
        exps = [(i, j) for i in range(d + 1) for j in range(d + 1 - i)]
        r = rank(([p**i * x**j for i, j in exps] for p, x in points))
        if r < len(exps):
            print(len(points), "puntos. Grado mínimo en F_1000003", d,
                  "rango al primer defecto", r)
            return d, r
    raise ValueError


def witness():
    # Parámetros publicados en la nota ternaria.
    a = 2816134227920149090593658294914023666771666730243949518119783139291668871203348134696461567532516987900626622102263509397684196
    ps = (401,409,419,421,433,439,443,449,457,463,467,479,487,491,503,521,
          523,541,547,563,571,587,593,599,601,607,613,617,619,631,641,643,
          647,653,659,673,683,691,709,727,733,739,743,751,757,761)
    assert all(1000003 % d for d in range(2, 1001))
    starts = [(p, -a % p) for p in ps]
    full = [(p, x) for p in ps for x in range(-a % p, 1595, p)]
    assert len(full) == 3 * len(starts) == 138
    assert len({x for p, x in full}) == 45
    assert curve_test(starts) == (9, 46)
    assert curve_test(full) == (16, 138)
    cells = {(t, x + t * p) for p, x in starts for t in range(3)}
    r = rank(([int(x + t * p == y) for p, x in starts] for t, y in cells))
    assert r == 38
    print("Rango de las proyecciones en tres tiempos", r)


if __name__ == "__main__":
    stress()
    witness()
