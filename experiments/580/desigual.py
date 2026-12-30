"""Perfiles suficientes para un separador de cuatro con lados desiguales."""
from functools import lru_cache


@lru_cache(None)
def perfiles(n, d, m):
    """d ramas de masa total n, tamaños entre 1 y m. Orden decreciente."""
    if d == 0:
        return [()] if n == 0 else []
    return [((i, w),) + v
            for i in range((n+d-1)//d, min(m, n-d+1)+1)
            for w in range(1, (i+1)//2+1)
            for v in perfiles(n-i, d-1, i)
            if not v or (i, w) >= v[0]]


def reparto(perfil, k, l, r):
    total = sum(w for i, w in perfil)
    for mask in range(1, 1 << len(perfil)):
        c = mask.bit_count()
        if 2*c > r+1:
            continue
        m = w = t = 0
        for j, (i, s) in enumerate(perfil):
            if (mask >> j) & 1:
                m += i
                w += s
                t += min(s-1, i-2*s+1)
        if 2 <= m <= k-2 and total-w <= l and w <= r and (t == 0 or c+t <= r-2):
            return True
    return False


if __name__ == '__main__':
    for a in range(6, 15):
        fallos = []
        casos = 0
        for k in range(2*a, 2*a+3):
            for d in range(2, a-3):
                for perfil in perfiles(k-1, d, k//2):
                    for l in range(k-a-3, a):
                        r = k-4-l
                        casos += 1
                        if not reparto(perfil, k, l, r):
                            fallos.append((k, l, r, perfil))
        print(a, casos, len(fallos), fallos)
