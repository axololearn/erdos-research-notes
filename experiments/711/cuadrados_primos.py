"""Control finito de posiciones, acarreos y presupuesto de los módulos."""
from fractions import Fraction
from math import isqrt, log, prod

if not __debug__:
    raise RuntimeError("Se requieren las comprobaciones con assert")


def prime(p):
    return p >= 2 and all(p % i for i in range(2, isqrt(p) + 1))


def check_local(p):
    q = p * p
    sq = {x * x % p for x in range(p)}
    for h in range(p):
        assert 4 * len(sq & {(h + x) % p for x in sq}) >= p - 1
    f = [(u % p)**2 + p * (u // p)**2 for u in range(q)]
    sizes = []
    for t in range(q):
        direct = {(b + t * u) % q for u, b in enumerate(f)}
        by_digit = set()
        for a in range(p):
            carry, r = divmod(a*a + t*a, p)
            for b in range(p):
                by_digit.add(r + p * ((carry + b*b + t*b) % p))
        assert direct == by_digit
        assert 8 * len(direct) <= (p + 1) * (3*p + 5)
        sizes.append(len(direct))
    print("p, mínimo, máximo, media", p, min(sizes), max(sizes),
          Fraction(sum(sizes), q))


def budget(x):
    primes = [p for p in range(3, x+1, 2) if prime(p)]
    assert x == primes[-1]
    theta = log(4/3) / log(2)
    doubled = [p for p in primes if p <= x**theta]
    top = prod(primes)
    removed = 1
    kept = primes[:]
    while removed < prod(doubled):
        removed *= kept.pop()
    k = len(primes)-len(kept)
    assert kept[:len(doubled)] == doubled
    Q = prod(kept) * prod(doubled)
    assert Q <= top and (k == 0 or Q * primes[-k] > top)
    inv_delta = prod(Fraction(2*p, p+1) for p in kept)
    inv_delta *= prod(Fraction(4*p, 3*p+5) for p in doubled)
    log_gain = log(inv_delta.numerator) - log(inv_delta.denominator) - len(primes)*log(2)
    print("x, duplicados, retirados, ganancia logarítmica", x,
          len(doubled), k, round(log_gain, 5))


def finite_gain(P, Y):
    """Testigos con y entero explícito. Sólo hace falta cribar el inicio y el final."""
    assert prime(P)
    assert 4**1000 > 3**1000 * 2**415 and Y**1000 < P**415
    primes = [p for p in range(3, Y+1, 2) if prime(p)]
    required = prod(primes)
    removed, k, candidate = 1, 0, P
    while removed < required:
        assert candidate > Y
        if prime(candidate):
            removed *= candidate
            k += 1
        candidate -= 2
    # Para los factores bajos conservados,
    # prod(1+1/p, p<=P) <= prod(1+1/a, 1<=a<=P) = P+1.
    ratio = prod(Fraction(4*p, 3*p+5) for p in primes) / (2**k * (P+1))
    assert ratio > P
    print("P, y elegido, duplicados, retirados, bits mínimos",
          P, Y, len(primes), k, ratio.numerator.bit_length()-ratio.denominator.bit_length()-1)


if __name__ == "__main__":
    for p in (3, 5, 7, 11, 13, 17, 19, 23):
        check_local(p)
    for x in (997, 9973, 99991):
        budget(x)
    finite_gain(9_999_999_967, 14_000)
