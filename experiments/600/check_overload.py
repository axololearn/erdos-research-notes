"""Control exacto de las piezas en notes/600/coste.md. Sólo biblioteca estándar."""
from itertools import combinations
from math import comb


if not __debug__:
    raise RuntimeError("Se requieren las aserciones de Python")


def block(t, doubled):
    cells = [k for k in range(t+2) for _ in range(1+(k<doubled))]
    edges = {(i,j) for i,j in combinations(range(len(cells)),2)
             if cells[i] != cells[j]}
    return cells, edges


def witnesses(cells, edges):
    neighbors = [0]*len(cells)
    for i,j in edges:
        neighbors[i] |= 1<<j
        neighbors[j] |= 1<<i
    return [(neighbors[i] & neighbors[j]).bit_count() for i,j in edges]


def first_jump_after_two():
    costs = []
    for k in range(5):
        cells, edges = block(2, k)
        for loss in range(4):
            ok = []
            for remove in combinations(sorted(edges), loss):
                w = witnesses(cells, edges-set(remove))
                if max(w) <= 3:
                    ok.append(min(w))
            if ok:
                assert max(ok) >= 1
                print(f"duplicadas={k}, aristas={len(edges)-loss}, "
                      f"borrados óptimos={len(ok)}")
                costs.append(loss)
                break
    assert costs == [0,0,1,2,3]
    coeff = [sum(costs[k]*comb(4,k)*comb(4-k,j-k)*(-1)**(j-k)
                 for k in range(j+1)) for j in range(5)]
    assert coeff == [0,0,6,-4,1]
    print("Polinomio del coste por bloque:", coeff)


def two_pairs():
    for t in range(2,101):
        cells, edges = block(t,2)
        singles = [i for i,c in enumerate(cells) if c>=2]
        initial = witnesses(cells, edges)
        assert sum(w>t+1 for w in initial) == comb(t,2)
        matching = set(zip(singles[::2], singles[1::2]))
        assert len(matching)==t//2
        w = witnesses(cells, edges-matching)
        assert 1 <= min(w) <= max(w) <= t+1
    print("Dos duplicaciones y reparación por emparejamiento: t=2 a 100")


if __name__ == "__main__":
    first_jump_after_two()
    two_pairs()
