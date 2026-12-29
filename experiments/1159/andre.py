"""Comprueba las dos normas y las secantes de hipérbolas en dos planos de André."""
from collections import Counter
from math import gcd


def check(p):
    e = p-1
    q = p**e
    V = range(q)
    units = range(1, q)
    # Coeficientes en F_p, reducidos módulo Z^e-2.
    digs = [tuple((v // p**i) % p for i in range(e)) for v in V]

    def encode(v):
        return sum((a % p) * p**i for i, a in enumerate(v))

    def multiply(x, y):
        co = [0]*e
        for i, a in enumerate(digs[x]):
            for j, b in enumerate(digs[y]):
                co[(i+j) % e] += a*b*(2 if i+j >= e else 1)
        return encode(co)

    mul = [[multiply(x,y) for y in V] for x in V]
    # En este anillo finito cada elemento no nulo induce una biyección.
    assert all(len(set(mul[x])) == q for x in units)
    sub = [[encode(a-b for a,b in zip(digs[x],digs[y])) for y in V] for x in V]
    inv = [None] + [mul[x].index(1) for x in units]

    def power(x,k):
        r = 1
        while k:
            if k & 1:
                r = mul[r][x]
            k >>= 1
            x = mul[x][x]
        return r

    frob = [[power(x,p**i) for x in V] for i in range(e)]
    norm = [power(x,(q-1)//(p-1)) for x in V]
    assert set(norm[1:]) == set(range(1,p))
    assert all(norm.count(t) == (q-1)//(p-1) for t in range(1,p))
    # Biyectiva, con i(t)=t-1. La fila cero da las horizontales.
    dirs = [[mul[a][frob[norm[a]-1][x]] if a else 0 for x in V] for a in V]
    assert all(len({dirs[a][x] for a in V}) == q for x in units)
    points = {(x,mul[norm.index(t)][frob[t % e][x]]) for t in (1,2) for x in V}
    assert len(points) == 2*q-1

    # Las verticales reciben el punto vertical del infinito, y la del infinito uno.
    hist = Counter({1:1})
    hist.update(1+n for n in Counter(x for x,y in points).values())
    for row in dirs:
        bins = [0]*q
        for x,y in points:
            bins[sub[y][row[x]]] += 1
        hist.update(bins)
    size = len(points)+1
    assert sum(hist.values()) == q*q+q+1
    assert min(hist) >= 1 and max(hist) <= p+1
    assert sum(i*n for i,n in hist.items()) == size*(q+1)
    assert sum(i*(i-1)*n for i,n in hist.items()) == size*(size-1)
    print("p", p, "q", q, "tamaño", size, "rectas", sorted(hist.items()))

    # Una hipérbola XY=c por clase de norma de c. Contar sin usar la traza.
    for w in range(1,p):
        c = norm.index(w)
        y = [None] + [mul[c][inv[x]] for x in units]
        assigned = [None] + [w*pow(norm[x],-2,p) % p for x in units]
        got = [0]*q
        sizes = Counter()
        for a in units:
            t = norm[a]
            s = t-1
            row = dirs[a]
            bins = [0]*q
            z = [None] + [sub[y[x]][row[x]] for x in units]
            for x in units:
                bins[z[x]] += 1
            if not s:
                assert max(bins) <= 2
                continue
            h = p**gcd(s,e)
            assert set(bins) <= {0,1,2,h+1}
            sizes[h+1] += bins.count(h+1)
            for x in units:
                if bins[z[x]] > 2:
                    assert t == assigned[x]
                    got[x] += 1
        for x in units:
            s = assigned[x]-1
            h = p**gcd(s,e)
            assert got[x] == ((q//h-1)//(h-1) if s else 0)
        print("norma", w, "clase sin torsión", assigned.count(1),
              "secantes de más de dos", sorted(sizes.items()))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Ejecutar sin desactivar las aserciones")
    for p in (3,5):
        check(p)
