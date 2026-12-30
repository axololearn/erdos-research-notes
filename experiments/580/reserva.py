"""Parámetros finitos de reserva.md. Aritmética entera, sin simulación."""
from math import comb


def check(k):
    a, p = k // 2, 4 * k // 15
    f = k - a + 1 - p
    L = 2 * p - (k - a) - 1
    assert 0 <= f <= k and (k - f) * (k - p) > k * (a - 1)
    if L <= 0:
        return 0
    den = comb(k, f)
    for b in sorted(range(1, k - p - a + 3), key=lambda b: abs(5*b - k)):
        w = k - b
        q = (w - a + 1) // 2
        u = a + q // 2
        h = q - p + b + 1
        if h <= 0 or not a <= u <= k or not 0 <= q <= w:
            continue
        if u*(w-q) < (k-u)*w or k*(w-p) <= w*(a-1):
            continue
        g = min(k, ((k-u+1)*h-1)//b+1)
        assert 1 <= g <= k and b*(g-1) < (k-u+1)*h
        i = L - 1
        if not (i < min(f, g) and k-g >= f):
            continue
        r, d = i*(k-g-f+i), (g-i+1)*(f-i+1)
        if d > r and k*comb(g,i)*comb(k-g,f-i)*d < (k-p-b-a+3)*den*(d-r):
            return b
    raise AssertionError(k)


if __name__ == "__main__":
    cases = [k for k in range(4, 7000) if check(k)]
    print("tamaños con L positivo", len(cases), min(cases), max(cases))
