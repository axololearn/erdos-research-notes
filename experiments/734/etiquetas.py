"""Comprobación de las dos pérdidas con etiquetas. Ejecutar con Python 3 -B."""
from itertools import combinations
from dos_opciones import multiply


def verify(polynomial):
    r = 1 << (polynomial.bit_length()-1)
    mul = lambda x, y: multiply(x, y, polynomial)
    inverse = {i: next(j for j in range(1, r) if mul(i,j) == 1) for i in range(1, r)}
    div = lambda x, y: mul(x, inverse[y])
    t = next(i for i in range(r) if mul(mul(i,i), i) == (i ^ 1))
    small = [(s&1) ^ (t if s&2 else 0) ^ (mul(t,t) if s&4 else 0) for s in range(8)]
    linear = lambda x: x ^ small[7]
    def mobius(x,u,k):
        if x == u:
            return None
        if x is None:
            return u
        return u ^ div(k, x ^ u)
    T = lambda x: mobius(x, small[2], small[3])
    U = lambda x: mobius(x, small[3], small[5])
    order = [small[i] for i in [0,7,2,1,3]] + [None] + [small[i] for i in [4,6,5]]
    for i,x in enumerate(order):
        assert (linear(x) if x is not None else None) == order[(1-i)%9]
        assert U(x) == order[(-i)%9] and T(x) == order[(7-i)%9]
    remaining = set(range(r))-set(small)
    chosen = set()
    while remaining:
        x = min(remaining)
        orbit = {x}
        for _ in range(9):
            x = linear(U(x))
            orbit.add(x)
        other = {linear(i) for i in orbit}
        assert orbit.isdisjoint(other)
        assert {T(i) for i in orbit} == {U(i) for i in orbit} == other
        chosen.update(orbit)
        remaining -= orbit | other
    rows = sorted({small[i] for i in [0,1,2,3,5]} | chosen)
    c = {i: mul(t^1, mul(i,i^1)) for i in rows}
    for i in [t,t^1]:
        c[i] = mul(i,i)
    assert len(rows) == r//2+1
    slope = lambda i,j: div(c[i]^c[j], i^j)
    assert all(len({slope(i,j) for j in rows if i != j}) == len(rows)-1 for i in rows)
    missing = {i: ({i} if i<2 else set()) for i in rows}
    inside = {i:set() for i in rows}
    sites = []
    for i,j in combinations(rows,2):
        for x in missing[i] | missing[j]:
            h = x ^ slope(i,j)
            sites.append(h)
            inside[i].add(h)
            inside[j].add(h)
    assert sorted(sites) == list(range(r))
    for i,j in combinations(rows,2):
        assert inside[i] & inside[j] == {x ^ slope(i,j) for x in missing[i] | missing[j]}
    print(f"r={r} m={len(rows)} parejas={len(rows)*(len(rows)-1)//2} L=1 completas={r-2}")


if __name__ == "__main__":
    for polynomial in (0b1011,0b1000010001):
        verify(polynomial)
