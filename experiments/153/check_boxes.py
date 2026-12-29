"""Controles enteros de notes/153/cajas.md. Ejecutar con python3 -I -B."""
from collections import Counter
from itertools import combinations, product
from math import prod
from random import Random

rng = Random(153)
stats = Counter()


def tuples(lengths):
    return product(*(range(m) for m in lengths))


def difference(x, y):
    return tuple(a-b for a, b in zip(x, y))


def residue(x, moduli):
    return tuple(a % m for a, m in zip(x, moduli))


def project(x, coeff):
    return sum(a*b for a, b in zip(x, coeff))


def sidon(values):
    return len({y-x for x, y in combinations(sorted(values), 2)}) == len(values)*(len(values)-1)//2


def additions(parent):
    # Añadir enteros tanto internos como externos preservando Sidon.
    used = {abs(y-x) for x, y in combinations(parent, 2)}
    ext = []
    for _ in range(400):
        x = rng.randrange(min(parent)-len(parent)**2, max(parent)+len(parent)**2+1)
        steps = [abs(x-y) for y in parent+ext]
        if min(steps) and len(set(steps)) == len(steps) and used.isdisjoint(steps):
            ext.append(x)
            used.update(steps)
        if len(ext) >= 10:
            break
    assert sidon(parent+ext)
    return ext


def check(moduli, pattern, coeff):
    M = prod(moduli)
    k = len(pattern)
    r = M-1-k*(k-1)
    B = [project(x, coeff) for x in pattern]
    assert len(set(B)) == k and sidon(B)
    modular = {}
    for x, y in product(pattern, repeat=2):
        if x != y:
            h = difference(x, y)
            modular[residue(h, moduli)] = h
    assert len(modular) == k*(k-1)
    extra = additions(B)
    A = B + extra
    D = max(A)-min(A)
    width = sum(abs(a)*(m-1) for a, m in zip(coeff, moduli))
    stats['patterns'] += 1
    stats['added_marks'] += len(extra)
    stats['max_dimension'] = max(stats['max_dimension'], len(moduli))
    if len({project(x, coeff) for x in tuples(moduli)}) < M:
        stats['noninjective_on_full_box'] += 1

    # Recortes de huecos, traslación al mínimo y escalas en unidades de 1/32.
    sums = sorted({x+y-2*min(A) for x in A for y in A})
    assert len(sums) == len(A)*(len(A)+1)//2
    gaps_cost = sum((32*(y-x))**2 for x, y in zip(sums, sums[1:]))
    clips_cost = 0
    for q in (4, 8, 16):
        lo, hi = ((32//(2*q))*D, (32//q)*D)
        clips = [max(0, min(32*y, hi)-max(32*x, lo)) for x, y in zip(sums, sums[1:])]
        number = sum(lo <= 32*s <= hi for s in sums)
        marks = sum(q*(x-min(A)) <= D for x in A)
        assert number <= marks*(marks+1)//2
        assert sum(clips) == hi-lo
        cost = sum(c*c for c in clips)
        assert (number+1)*cost >= (hi-lo)**2
        clips_cost += cost

        lengths = tuple((m+q-1)//q for m in moduli)
        U = list(tuples(lengths))
        u = len(U)
        T = [project(x, coeff) for x in U]
        assert q*(max(T)-min(T)) <= 2*width
        if len(set(T)) < u:
            assert k*(k-1)*q <= len(moduli)*2**(len(moduli)-1)*M
            stats['scales_with_kernel'] += 1
            continue
        stats['scales'] += 1
        # Identidades y desigualdades de segundo momento en el grupo.
        counts = Counter(residue(difference(b, x), moduli) for b in pattern for x in U)
        assert sum(counts.values()) == k*u
        ss = sum(z*z for z in counts.values())
        assert ss <= k*u+u*(u-1)
        assert M*ss-(k*u)**2 <= M*(k+r)*u
        # Cajas consecutivas con último recorte extendido y control de (1).
        starts = [[min(s, m-l) for s in range(0, m, l)] for m, l in zip(moduli, lengths)]
        for s in product(*starts):
            occ = sum(all(a <= x < a+l for x, a, l in zip(b, s, lengths)) for b in pattern)
            enlarged = prod(min(2*l-1, m) for m, l in zip(moduli, lengths))
            error = max(0, M*occ*u-enlarged*k*u)
            assert error**2 <= M**2*enlarged*(k+r)*u
            stats['boxes'] += 1

        low = {}
        for h in product(*(range(1-l, l) for l in lengths)):
            low[project(h, coeff)] = h
        for start in sorted(set(extra + [min(A), max(A)-D//q])):
            P = [x for x in extra if 0 <= q*(x-start) <= D]
            m = len(P)
            F = set()
            absent = 0
            carried = 0
            for x, y in product(P, repeat=2):
                if x == y or x-y not in low:
                    continue
                h = low[x-y]
                g = residue(h, moduli)
                assert any(g) and g not in F
                F.add(g)
                if g not in modular:
                    absent += 1
                    continue
                diff = modular[g]
                assert diff != h
                assert any(abs(a-b) == z and l > 1 and z > q
                           for a, b, z, l in zip(diff, h, moduli, lengths))
                carried += 1
            assert absent <= r and absent+carried == len(F)
            stats['absent'] += absent
            stats['carries'] += carried
            pts = Counter(x+y for x, y in product(P, T))
            energy = sum(c*c for c in pts.values())
            assert energy <= (m+len(F))*u
            assert energy*len(pts) >= (m*u)**2
            if width <= 2*D:
                assert q*(m*u)**2 <= (5*D+q)*energy
            stats['intervals'] += 1
    assert clips_cost <= gaps_cost


def run():
    # Ejemplos cíclicos, incluida una proyección no inyectiva en toda la caja.
    check((13,), [(j,) for j in (0, 1, 3, 9)], (-3,))
    check((7, 7), [(x, x*x % 7) for x in (0, 1, 3)], (5, 1))
    for p in (7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59):
        g = next(g for g in range(2, p) if len({pow(g, j, p) for j in range(p-1)}) == p-1)
        for a in (1, p-1):
            b, c = rng.randrange(p), rng.randrange(p)
            parabola = [(x, (a*x*x+b*x+c) % p) for x in range(p)]
            check((p, p), parabola, (2*p, 1))
            check((p, p), parabola[1:-1], (1, -2*p-1))
        # Índice exponencial separado por CRT, con factores de orden pequeño.
        for divisor in (1, 2, 3, 4, 5):
            if (p-1) % divisor:
                continue
            other = (p-1)//divisor
            if any(other % j == divisor % j == 0 for j in range(2, divisor+1)):
                continue
            rows = [(x % divisor, x % other, pow(g, x, p)) for x in range(p-1)]
            check((divisor, other, p), rows, (-1, 2*divisor, 4*(p-1)))
    assert stats['noninjective_on_full_box'] and stats['carries'] and stats['absent']
    for key, value in sorted(stats.items()):
        print(key, value)


if __name__ == '__main__':
    run()
