"""Controles finitos de unidades y posiciones. Sólo biblioteca estándar."""
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd

if not __debug__:
    raise SystemExit("Las comprobaciones requieren aserciones activadas.")


def recurrence(p, j):
    d = F(1)
    for _ in range(j - 1):
        d -= F(p - 1, 2 * p) * d * d
    return F(p - 1, p) * d * (1 - F(p - 2, 2 * p) * d)


def rational_bounds(p):
    b = F(1)
    d = F(1)
    for j in range(1, 12):
        b -= b * b / 2
        e = recurrence(p, j)
        assert 1 - F(1, p * p) <= e / b <= 1 + d / p
        d -= F(p - 1, 2 * p) * d * d


def first_digit(p):
    # Acumular las transiciones de dos hojas con reposición.
    for t, y in product(range(p), repeat=2):
        trans = [[0] * p for _ in range(p)]
        hit = 0
        for c, ell in product(range(p), repeat=2):
            roots = [a for a in range(1, p)
                     if (a * a + (t + ell) * a + c - y) % p == 0]
            hit += bool(roots)
            for a, b in product(roots, repeat=2):
                trans[a][b] += 4 // (len(roots) ** 2)
        assert F(hit, p * p) == recurrence(p, 1)
        copy = F(p + 5, 2 * (p + 2))
        for a, b in product(range(1, p), repeat=2):
            assert F(trans[a][b] * (p - 1), 4 * hit) == (
                copy * (a == b) + (1 - copy) / (p - 1)
            )


def two_digits(p, all_linear):
    q = p * p
    domain = [u for u in range(q) if u % p]
    hit = [[0] * q for _ in range(q)]
    collision = [[[0] * q for _ in range(q)] for _ in range(q)]
    # Con dos niveles hay a lo sumo cuatro hojas. Escalar por 12 evita redondeos.
    weights = [[[0] * q for _ in range(q)] for _ in range(q)]
    n = 0
    # Omitir la rama baja cero, que no admite entradas.
    for raw in product(range(p), repeat=2 + (p - 1) * (1 + int(all_linear))):
        c, ell = raw[:2]
        constants = (0,) + raw[2:p+1]
        linear = (0,) + raw[p+1:] if all_linear else (0,) * p
        n += 1
        image = {}
        for u in domain:
            b, a = divmod(u, p)
            image[u] = (a*a + c + ell*a
                        + p * (b*b + constants[a] + linear[a]*b)) % q
        for t in range(q):
            if all_linear:
                fibers = {}
                for u in domain:
                    fibers.setdefault((image[u] + t*u) % q, []).append(u)
                for y, roots in fibers.items():
                    assert len(roots) <= 4
                    hit[t][y] += 1
                    for u in roots:
                        weights[t][y][u] += 12 // len(roots)
                    for u, v in combinations(roots, 2):
                        collision[t][u][v] += 1
            else:
                for y in {(image[u] + t*u) % q for u in domain}:
                    hit[t][y] += 1
    for t in range(q):
        for y in range(q):
            assert F(hit[t][y], n) == recurrence(p, 2)
            if all_linear:
                assert all(weights[t][y][u] * len(domain) == 12 * hit[t][y]
                           for u in domain)
        if all_linear:
            for u, v in combinations(domain, 2):
                assert collision[t][u][v] * q == n * gcd(u-v, q)
    print("p", p, "lineales interiores", all_linear,
          "árboles", n, "aciertos por t,y", hit[0][0],
          "densidad", recurrence(p, 2))


if __name__ == "__main__":
    for p in (3, 5, 7, 11, 13, 17, 19):
        rational_bounds(p)
        first_digit(p)
    two_digits(3, False)
    two_digits(5, False)
    two_digits(3, True)
