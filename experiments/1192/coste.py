"""Cotas inferiores exactas de tamaño para cubrir m blancos en cualquier grupo."""
from math import comb, log


def first_failure(n, r, m, strict):
    """Menor D para el que deja de aplicar la obstrucción por conteo."""
    N = n**r
    assert n > 1 and r >= 2 and 1 <= m <= N
    target = comb(N, m) if strict else N**m

    def blocked(d):
        if strict:
            return comb(N, d) * comb(d**r, m) < target
        return N**d * d**(r*m) < target

    lo, hi = 0, n
    assert blocked(lo) and not blocked(hi)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if blocked(mid):
            lo = mid
        else:
            hi = mid
    assert blocked(hi-1) and not blocked(hi)
    return hi


if __name__ == "__main__":
    print("r n m W D_potencias D_binomial")
    for r in (2, 3, 4):
        for n in (10, 100, 1000):
            L = log(n)
            for m in (n // 2, n, int(n * L)):
                W = m / L * (1 + log(n * L / m))
                d = first_failure(n, r, m, False)
                e = first_failure(n, r, m, True)
                assert d <= e
                print(r, n, m, round(W, 2), d, e)
