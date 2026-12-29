"""Pruebas finitas de notes/153/recortes.md. Python estándar, sin ficheros auxiliares."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import comb, isqrt
from random import Random

stats = Counter()
rng = Random(153)


def labels(A):
    pairs = {(b-a): (i,j) for (i,a),(j,b) in combinations(enumerate(A), 2)}
    assert all(d > 0 for d in pairs) and len(pairs) == comb(len(A),2)
    return pairs


def probability_test(k, graph):
    # Cuenta todos los subconjuntos independientes según tamaño.
    if not graph:
        return
    degree = Counter(v for edge in graph for v in edge)
    D = max(degree.values())
    e = len(graph)
    by_size = Counter()
    masks = [(1 << a) + (1 << b) for a,b in graph]
    for X in range(1 << k):
        if all((X & mask) != mask for mask in masks):
            by_size[bin(X).count("1")] += 1
    for p in (Q(1,4), Q(1,2), Q(3,4), Q(1)):
        actual = sum(c*p**s*(1-p)**(k-s) for s,c in by_size.items())
        exponent = Q(1,2)*e*p*p*min(1, 1/(4*p*D))
        # (1−a/64)^64 ≤ exp(−a) para 0 ≤ a < 64.
        assert exponent < 64 and actual <= (1-exponent/64)**64
        stats["probability_tests"] += 1


def check(H, P, radius):
    k,m = len(H),len(P)
    lh,lp = labels(H),labels(P)
    edges = {edge:lp[d] for d,edge in lh.items() if d in lp and d <= radius}
    assert len(set(edges.values())) == len(edges)
    maximum = max(Counter(x for e in edges for x in e).values(),default=0)
    probability_test(k, edges)
    T = isqrt(4*m)
    large = set()
    for sign in (1,-1):
        sizes = Counter(x-sign*h for x in P for h in H)
        high = [z for z,l in sizes.items() if l>T]
        S = sum(sizes[z] for z in high)
        assert S*S <= m*(S+len(high)*(len(high)-1)) and 3*S <= 4*m
        large.update((sign,z) for z in high)
    kept = {}
    for (a,b),(x,y) in edges.items():
        if (1,P[x]-H[a]) not in large and (-1,P[x]+H[b]) not in large:
            kept[a,b] = x,y
    assert 3*(len(edges)-len(kept)) <= 4*m*maximum
    stats["graphs"] += 1
    stats["kept"] += len(kept)
    stats["removed"] += len(edges)-len(kept)
    for h in range(k):
        F = [label for edge,label in kept.items() if h in edge]
        degree = Counter(i for edge in F for i in edge)
        assert max(degree.values(),default=0) <= 2*T
        if not F:
            continue
        # Enumeración exacta de Y con θ=1/2.
        masks = [(1 << i) + (1 << j) for i,j in F]
        values = [sum((Y & b) == b for b in masks) for Y in range(1 << m)]
        assert 4*sum(values) == len(values)*len(F)
        variance = sum((4*z-len(F))**2 for z in values)
        assert variance <= len(values)*len(F)*(4+8*T)
        cutoff = Q(maximum,2)
        assert sum(z for z in values if z>cutoff)*cutoff*4 <= variance
        stats["local_graphs"] += 1


def greedy(size, limit):
    A = []
    available = list(range(limit))
    rng.shuffle(available)
    for x in available:
        B = sorted(A+[x])
        if len({b-a for a,b in combinations(B,2)}) == comb(len(B),2):
            A = B
        if len(A)==size:
            break
    return A


def run():
    for k in range(6,12):
        H = greedy(k,600)
        assert len(H) == k
        for P in ([h+13 for h in H], [917-h for h in reversed(H)],
                  sorted(H[1:]), *(greedy(k,400) for _ in range(4))):
            for radius in (110,320,1000):
                check(H,P,radius)
    assert stats["removed"] and stats["kept"]
    for key,value in sorted(stats.items()):
        print(key,value)


if __name__ == "__main__":
    run()
