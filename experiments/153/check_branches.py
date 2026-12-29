"""Controles de identidades y radicales de ramas.md y curvaturas.md.

No pretende comprobar numéricamente la estimación asintótica de Bombieri.
"""
from collections import Counter
from itertools import product

if not __debug__:
    raise RuntimeError("Se requieren las aserciones de Python")


def polynomial(f, x, p):
    a, b, c = f
    return (a*x*x + b*x + c) % p


def test_radicals(p):
    # Referencia x². j=2x². Se incluyen todas las otras curvaturas
    # distintas de 1, salvo la propia rama j.
    j = (2, 0, 0)
    affine = {}
    other = set()
    moving = tangents = 0
    for a, b, c in product(range(2, p), range(p), range(p)):
        if (a, b, c) == j:
            continue
        # Radical en X: (X-a z-b/2)^2 + (1-a)(f_i(z)-f_j(z)).
        B = b * pow(2, -1, p) % p
        # Enumerar las raíces X=Lz+T sobre F_p por comparación de coeficientes.
        slopes = {(a+r) % p for r in range(p) if (r*r+(1-a)*(a-2)) % p == 0}
        lines = {(L, T) for L in slopes for T in range(p)
                 if ((T-B)**2 + (1-a)*c) % p == 0
                 and (2*(L-a)*(T-B) + (1-a)*b) % p == 0}
        assert len(lines) in (0, 2)
        if lines:
            tangents += 1
            assert any(L for L, T in lines)
            for line in lines:
                assert line not in affine
                affine[line] = (a, b, c)
                moving += int(line[0] != 0)
        else:
            coeff = (a, B, (B*B+(1-a)*c) % p)
            assert coeff not in other
            other.add(coeff)
    return tangents, moving


def test_tuple(p):
    # Se incluyen dos ramas de igual curvatura, tangencias, y una
    # raíz constante de la familia activa con j=2x².
    inv = pow(2, -1, p)
    critical = 2*pow(3, -1, p) % p
    anchor = (1, 3, 2)
    families = [(2, 0, 0), (2, 0, 3), (2, 2, 1), (critical, 0, 0)]
    H = max(2, p//6)
    J = set(range(H))
    C = {(x+z) % p for x in J for z in range(-H, H+1)}
    kernel = Counter((u-v) % p for u in range(H) for v in range(H))
    tuples = centers = 0
    for d, v in product(range(p), repeat=2):
        options = []
        for a, b, c in families:
            B = ((2*d+3-b)*inv) % p
            r = (B*B + (1-a)*(c+v)) % p
            roots = {(s-B)*pow(1-a, -1, p) % p for s in range(p)
                     if s*s % p == r}
            direct = {z for z in range(p)
                      if (polynomial(anchor, z+d, p)-polynomial((a,b,c), z, p)
                          -polynomial(anchor, d, p)-v) % p == 0}
            assert roots == direct
            options.append(roots)
        for zs in product(*options):
            tuples += 1
            for j, z in enumerate(zs):
                x = (z+d) % p
                for i, (a, b, c) in enumerate(families):
                    B = ((2*d+3-b)*inv) % p
                    rad = (B*B+(1-a)*(c+v)) % p
                    after = ((x+3*inv-a*z-b*inv)**2+(1-a)*
                             (polynomial(families[i], z, p)-polynomial(families[j], z, p))) % p
                    assert rad == after
            if J.intersection(zs):
                centers += 1
                for u in set(range(p))-C:
                    assert any(kernel[(z-u) % p] == 0 for z in zs)
    return tuples, centers


def resonant(p):
    # Pendientes repetidas, con resonancias no triviales.
    D = [1, 1, 1, 3, 3]
    c = [0, 1, 2, 0, 1]
    total = resonances = 0
    for freq in product(range(p), repeat=4):
        freq += (-sum(freq) % p,)
        total += 1
        U = [sum(freq[i] for i in range(5) if D[i] == d) % p for d in (1, 3)]
        V = [sum(freq[i]*c[i] for i in range(5) if D[i] == d) % p for d in (1, 3)]
        if not any(U+V):
            resonances += 1
        for j in range(5):
            # Residuos en los polos de z D_j U + V - c_j U.
            exceptional = [z for z in range(p) if all(
                (z*(D[j]-d)*u + v - c[j]*u) % p == 0
                for d, u, v in zip((1, 3), U, V))]
            if any(U+V):
                assert len(exceptional) <= 1
            else:
                assert len(exceptional) == p
    return total, resonances


for p in (5, 7, 11, 13, 17, 19, 23, 29, 31):
    print(p, *test_radicals(p), *test_tuple(p))
for p in (5, 7, 11):
    print("resonancias", p, *resonant(p))
