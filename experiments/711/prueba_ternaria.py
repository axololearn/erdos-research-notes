"""Comprobación independiente de los múltiplos en la ventana de una obstrucción."""
from math import isqrt
from busca_ternaria import solve,primes

if not __debug__:
    raise RuntimeError("Se necesitan las aserciones")

def check(n,h,rows):
    c = 1 + max(x[0]-p for p,x in rows.items())
    a,mod = 0,1
    for p,row in sorted(rows.items()):
        assert n//2 < p <= n
        assert p > 1 and all(p%d for d in range(2,isqrt(p)+1))
        a += mod * (((c-row[0]-a)*pow(mod,-1,p)) % p)
        mod *= p
        assert 0 <= a < mod
    if not a:
        a = mod
    union = set()
    for p,row in rows.items():
        multiple = [x for x in range(h) if (a+x)%p==0]
        assert multiple == [x-c for x in row]
        assert len(multiple) == 3
        union.update(multiple)
    assert len(union) < len(rows)
    print(f"n={n} H={h} pasos={len(rows)} unión={len(union)} c={c}")
    print(f"a={a}")
    return a,len(rows),len(union)

if __name__ == "__main__":
    rows = solve(773,579,[2,6,-18,54,162],primes(773))
    a,m,u = check(761,1595,rows)
    assert (m,u)==(46,45)
