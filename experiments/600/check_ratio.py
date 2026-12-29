"""Finite controls for cociente.md and prioridad.md. Python 3.10+, assertions enabled."""
from itertools import combinations
from fractions import Fraction
if not __debug__:
    raise RuntimeError("Run without -O")


def triangular(g, bound):
    return all(0 < (g[i] & g[j]).bit_count() <= bound
               for i in range(len(g)) for j in range(i) if (g[i] >> j) & 1)


def components(h):
    unseen = set(h)
    while unseen:
        start = unseen.pop()
        queue, part = [start], {start}
        for v in queue:
            other = unseen & h[v]
            queue.extend(other)
            part.update(other)
            unseen.difference_update(other)
        yield part


def priority(h, base):
    comp = next(components(h))
    triangles = [{v,a,b} for v in comp for a,b in combinations(h[v],2)
                 if v < min(a,b) and b in h[a]]
    if triangles:
        for t in triangles:
            for v in t:
                if len(h[v]) == 2:
                    return v
        t = triangles[0]
        v = min(t)
        x, = h[v]-t
        return x if len(h[x]) == 1 else v
    delta = min(len(h[v]) for v in comp)
    if delta == 2:
        for v in comp:
            if len(h[v]) == 2 and any(len(h[w]) == 2 for w in h[v]):
                return v
    if delta == 3:
        for v in comp:
            if h[v]-base[v]:
                return v
    return min(comp,key=lambda v:len(h[v]))


def selection(base, nodes, improved):

    h = {v: set(base[v]) for v in nodes}
    live = {v for v in h if len(h[v]) == 3}
    selected = set()
    n_edges = sum(map(len, h.values())) // 2
    m = 3*len(h)-n_edges
    gain = 0
    while h:
        v = priority(h, base) if improved else min(h, key=lambda x: (len(h[x]), h[x] <= live, x))
        if improved:
            old = next(components(h))
            term = len(old) in (3,4) and all(len(h[x]) == len(old)-1 for x in old)
            delta = len(h[v])
        remove = h[v] | {v}
        selected.add(v)
        new = set()
        for w in h[v] & live:
            if len(h[w] - remove) == 2:
                new.add(tuple(sorted(h[w]-remove)))
        if improved:
            added = sum(b not in h[a] for a,b in new)
            removed = any(h[x]-base[x] for x in remove)
        for w in remove:
            for z in h[w]-remove:
                live.discard(z)
                h[z].discard(w)
        for w in remove:
            live.discard(w)
            del h[w]
        for a,b in new:
            h[a].add(b)
            h[b].add(a)
        nxt = sum(map(len, h.values()))//2
        saving = 6 - 3*len(remove) + n_edges - nxt
        assert saving >= 0
        if improved:
            if not term:
                created = sum(bool(old & c) and len(c) == 3 and all(len(h[x]) == 2 for x in c)
                              for c in components(h))
                if saving:
                    assert added+created <= 2*saving
                    if delta == 3 and len(selected) > 1:
                        assert removed
                else:
                    assert len(selected) == 1 and added == 3 and created == 0
            elif len(old) == 4 and old != nodes:
                assert sum(len(h0 & old) for x,h0 in base.items() if x in old) <= 6
        gain += saving
        n_edges = nxt
    assert all(not (base[v] & selected) for v in selected)
    assert all(len(base[v] & selected) <= 2 for v in nodes)
    assert 6*len(selected) == m+gain
    if gain:
        assert (2 if improved else 3)*gain >= len(selected)
        assert 17*3*len(selected) >= 9*m
    return selected, m, gain


def graph(n, edges):
    g = [0]*n
    for i,j in edges:
        g[i] |= 1 << j
        g[j] |= 1 << i
    return g


def run(n):
    pairs = list(combinations(range(n),2))
    triple = [(set(t),set(combinations(t,2))) for t in combinations(range(n),3)]
    count = regular = tetra = octa = 0
    g = [0]*n
    for code in range(1,1 << len(pairs)):
        i,j = pairs[(code & -code).bit_length()-1]  # Gray order
        g[i] ^= 1 << j
        g[j] ^= 1 << i
        if not triangular(g,2):
            continue
        count += 1
        ids = [i for i, (_,e) in enumerate(triple)
               if all((g[u] >> v) & 1 for u,v in e)]
        h = {i:set() for i in ids}
        for i,j in combinations(ids,2):
            if triple[i][1] & triple[j][1]:
                h[i].add(j)
                h[j].add(i)
        selected_edges = set()
        for nodes in components(h):
            selection(h,nodes,False)
            take, m, gain = selection(h,nodes,True)
            E = set.union(*(triple[i][1] for i in nodes))
            assert len(E) == m
            for t in take:
                selected_edges.update(triple[t][1])
            if gain:
                regular += 1
            else:
                deg = sorted(v.bit_count() for v in graph(n,E) if v)
                if deg == [3]*4:
                    tetra += 1
                else:
                    assert deg == [4]*6
                    octa += 1
        assert 4*len(selected_edges) >= sum(v.bit_count() for v in g)
        assert triangular(graph(n, selected_edges),1)
    print(n, count, regular, tetra, octa, flush=True)


def rounding():
    p = Fraction(31,3000)
    assert (1-3*p)*Fraction(9,17) == Fraction(513,1000) > Fraction(20,39)
    assert Fraction(6,11)*(1-3*Fraction(49,3000)) > Fraction(14,27)
    for u in (Fraction(2,125),Fraction(49,3000)):
        assert Fraction(1,2)+Fraction(3,2)*u-20*u*u > Fraction(14,27)
    for g,b in [(4,1),(6,2)]:
        assert Fraction(g,2*b) >= Fraction(3,2)
        assert (Fraction((1+b)*g*(g-1),4*b) +
                Fraction(g*(g-1)*3000,2*b*2999)) < 20
    for u in (Fraction(1,100),p):
        assert Fraction(1,2)+Fraction(3,2)*u-20*u*u >= Fraction(513,1000)

if __name__ == '__main__':
    rounding()
    print("n admissible_nonempty positive_steps_components K4 K222")
    for n in range(3,8):
        run(n)
