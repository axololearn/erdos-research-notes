"""Controles racionales de diagonales.md y mismo-indice.md. Python 3."""
from fractions import Fraction as Q
from itertools import combinations, product
from collections import Counter
from math import comb

if not __debug__:
    raise SystemExit("Ejecutar sin -O para activar las comprobaciones.")


def local_mean(z):
    """Recuento por ternas de máscaras de las contribuciones de tipo dos."""
    masks = {}
    for size, prob in ((1, max(-z, 0)), (2, 1-abs(z)), (3, max(z, 0))):
        if prob:
            for mask in combinations(range(3), size):
                masks[mask] = prob / comb(3, size)
    assert sum(masks.values()) == 1
    mean = 0
    for x, y, w in product(masks, repeat=3):
        l = {(i, j) for i in x for j in y if i != j}
        a = {i for i, j in l}
        b = {j for i, j in l}
        if z <= 0 and not (len(x) == len(y) == len(w) == 2 and x != y):
            blocks = [(a, b)]
        elif len(x) == len(y) == 3 or (max(len(x), len(y)) == 3 and len(w) == 3):
            blocks = [
                ({i for i, j in l if k not in (i, j)},
                 {j for i, j in l if k not in (i, j)})
                for k in w]
        elif len(x) <= len(y):
            blocks = [({i}, {j for k, j in l if k == i}) for i in x]
        else:
            blocks = [({i for i, k in l if k == j}, {j}) for j in y]
        assert len(blocks) <= len(w)
        use = Counter()
        links = 0
        for left, right in blocks:
            tris = {(i, j) for i, j in l if i in left and j in right}
            assert all(1 <= sum(i == k for k, j in tris) <= 2 for i in left)
            assert all(1 <= sum(j == k for i, k in tris) <= 2 for j in right)
            links += len(left)+len(right)
            use.update(tris)
        assert all(v <= 1 for v in use.values())
        assert all(use[i, j] == 1 for i, j in l if any(k not in (i, j) for k in w))
        mean += masks[x]*masks[y]*masks[w]*links/2
    return mean


def double_type(z):
    if z <= 0:
        return (2+z)*(1+z/3)+(1+z)**3/3
    return (7+4*z+7*z*z)/3


def scales():
    for z in map(Q, ("-1/3", "-1/4", "-1/6", "0", "1/6", "1/3", "1/2")):
        assert local_mean(z) == double_type(z)
    for c in (Q(11, 5), Q(441, 200)):
        e = c-Q(11, 5)
        for a, b, d in ((Q(28, 27), Q(11, 45), Q(1, 45)),
                        (Q(11, 9), Q(7, 15), Q(2, 15)),
                        (Q(4, 3), -Q(1, 5), Q(1, 45)),
                        (Q(7, 3), -Q(13, 15), Q(2, 15))):
            assert (b-e)**2 < 4*a*(d-e)
        assert 6*Q(5, 9)**3*Q(13, 9) > c*Q(2, 3)
        assert 4*Q(5, 9)**2*Q(17, 9) > c
    print("Máscaras de tipo dos y discriminantes correctos.")


def fixed_index():
    """R vale 1, -1 y 0 con probabilidades 3/30, 7/30 y 20/30."""
    rho = Q(3, 10)
    t = Q(103, 50)
    def margin(k, loss):
        return Q(64, 27)-t+(Q(16, 9)+4*rho/3-t)*k/2-Q(8, 3)*loss
    counts = {0: 1}
    for k in range(19):
        assert sum(counts.values()) == 30**k
        loss = Q(sum(v*max(i, 0) for i, v in counts.items()), 30**k)
        diff = margin(k, loss)
        if k == 3:
            assert diff == -Q(1, 540)
        else:
            assert diff >= Q(k, 1620)
        nxt = Counter()
        for j, count in counts.items():
            for step, w in ((-1, 7), (0, 20), (1, 3)):
                nxt[j+step] += w*count
        counts = nxt
    assert margin(19, Q(1, 2)) >= Q(19, 1620)
    assert margin(20, Q(1, 2))-margin(19, Q(1, 2)) >= Q(1, 1620)
    assert Q(7, 60)+Q(20, 30)+Q(6, 30) <= 1
    bonus = 6*rho*Q(1, 9)*Q(2, 3)**5/9
    assert bonus >= Q(2, 1620)
    print("Márgenes para 0 a 18 y barrera lineal desde 19 correctos.")
    print("Ahorro en propuestas contadas dos veces >=", bonus)


def repeated_deletions():
    """Refuerzo del informe 39 con rho=1/3, C=829/400."""
    c = Q(829, 400)
    def margin(k, loss):
        return Q(64, 27)-c+(Q(20, 9)-c)*k/2-Q(8, 3)*loss
    assert margin(0, 0) > 0
    state = {0: 1}
    by_incidence = {}
    for k in range(1, 20):
        nxt = Counter()
        for j, multiplicity in state.items():
            for shift, weight in ((-1, 2), (0, 6), (1, 1)):
                nxt[j+shift] += weight * multiplicity
        state = nxt
        assert sum(state.values()) == 9**k
        loss = Q(sum(v*max(i, 0) for i, v in state.items()), 9**k)
        by_incidence[k] = margin(k, loss)/k
    threshold = margin(19, Q(1, 2))/19
    assert threshold == Q(8357, 410400)
    assert min(by_incidence.values()) == -Q(1447, 116640) > -threshold
    worst = min((u+v+Q(2, 9)*Q(2, 3)**(k+l-1), k, l)
                for k, u in by_incidence.items() for l, v in by_incidence.items())
    assert worst == (Q(5179, 15746400), 4, 4)
    print("Margen mínimo de los pares de incidencias", worst)


if __name__ == "__main__":
    scales()
    fixed_index()
    repeated_deletions()
