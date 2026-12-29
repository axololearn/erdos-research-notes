"""Comprobaciones finitas de notes/864/fibras.md. Python 3 sin dependencias.

python3 experiments/864/fibras.py
"""
from itertools import combinations, product
from collections import Counter
from math import sqrt


def slices(p, ell, coeff, rhs, eps):
    """Incidencias brutas por posición. Compara el recuento directo con la fibra."""
    q = sorted({pow(x, ell, p) for x in range(1, p)})
    h = len(q)
    assert h * ell == p-1
    inv = {u: pow(u, -1, p) for u in q}
    places = [Counter() for _ in range(4)]
    a0, a1, a2, a3 = coeff
    for u, v, w in product(q, repeat=3):
        t = u*v*w % p
        if eps == -1:
            t = inv[t]
        if (a0*u + a1*v + a2*w + a3*t - rhs) % p == 0:
            for cnt, z in zip(places, (u, v, w, t)):
                cnt[z] += 1
    max_error = 0
    exc = 0
    for i, cnt in enumerate(places):
        c1, c2, c3 = (c for j, c in enumerate(coeff) if j!=i)
        bad = 0
        for a in q:
            l = rhs - coeff[i]*a
            if eps == 1 and i != 3:
                exceptional = (c1*c2 + c3*a*l) % p == 0
                def count(b, c):
                    return (c1*b + c2*c + c3*a*b*c - l) % p == 0
            else:
                k = inv[a] if eps == -1 else a
                exceptional = (l**3 - 27*c1*c2*c3*k) % p == 0
                def count(b, c):
                    return ((c1*b + c2*c - l)*b*c + c3*k) % p == 0
            assert sum(count(b, c) for b, c in product(q, repeat=2)) == cnt[a]
            assert cnt[a] <= 2*h
            if exceptional:
                bad += 1
            else:
                max_error = max(max_error, abs(cnt[a]-p/ell**2)/sqrt(p))
        assert bad <= 4
        exc += bad
    return exc, max_error


def triples(n):
    """Enumeración de A y de las restricciones locales de solapamiento."""
    for r in range(1, (n-1)//2+1):
        for mags in combinations(range(1, (n-1)//2 + 1), r):
            for signs in product((1,-1), repeat=r):
                a = [s*z % n for z,s in zip(mags, signs)]
                edges = [[(j,k) for j,b in enumerate(a)
                           for k,c in enumerate(a) if (b+2*y-c)%n==0 or (b+2*y+c)%n==0]
                         for y in a]
                for ed in edges:
                    assert 3*r-n<=len(ed)<=r
                    degrees = Counter(z for pair in ed for z in pair)
                    assert max(degrees.values(), default=0)<=3
                yield a,edges


def weights(n,den):
    """Prueba la parte combinatoria en malla, incluso los extremos de igualdad."""
    valid = 0
    tight = 0
    for a,edges in triples(n):
        r = len(a)
        if r*3<n:
            continue
        for d in product(range(den), repeat=r):
            if any(2*d[i]+d[j]+d[k]<den for i,ed in enumerate(edges) for j,k in ed):
                continue
            s = den*r-sum(d)
            e = min(d)
            assert 3*s-n*den<=r*e
            for ell in range(1,r+1):
                if s>ell*den-max(0,2*ell-r)*min(e,den//2):
                    continue
                assert 3*s*s<=n*ell*den**2
                valid+=1
                if 3*s*s==n*ell*den**2:
                    assert n==3*ell and r==ell and sum(d)==0
                    # Las cuádruplas de cuatro índices distintos no entran en el anclaje.
                    if all((x+y+z-t)%n and (x+y+z+t)%n for x,y,z,t in product(a,repeat=4)):
                        assert len({x%3 for x in a})==1
                        tight+=1
    return valid,tight


if __name__ == '__main__':
    # Contraejemplo de la revisión a la (2) original, en unidades de h.
    for p in [17,37,101,257]:
        h = (p-1)//2
        assert 1 > 2*h - 3*(h-1)
        assert 1 <= 2*h - 3*min(h-1,h/2)
    results = [slices(p,ell,coeff,rhs,eps)
               for p,ell in [(37,1),(73,2),(109,3),(193,4),(241,6),(433,9)]
               for coeff,rhs in [((1,1,1,1),0),((1,1,1,1),4),((1,3,8,12),14)]
               for eps in (1,-1)]
    print('Sistemas',len(results),'excepciones',sum(x for x,_ in results),
          'máximo error/√p',round(max(x for _,x in results),6))
    for n in range(3,14):
        print('n',n,'válidos, igualdades',weights(n,4))
