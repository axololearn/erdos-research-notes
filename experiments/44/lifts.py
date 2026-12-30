"""Quadratic residue multiplicities in Z/p². No external libraries.
For p up to 13 enumerate all possibilities up to affine normalisation,
stopping at the first witness if there is one.
"""
from itertools import combinations
from collections import Counter


def solve(p):
    modulus = p*p
    residues = {i*i % p for i in range(1, p)}
    order = []
    while residues:
        # Prefer a residue with many short additive dependencies.
        old = [0]+order
        def score(v):
            return (v == 1, sum((v-i-j+k) % p == 0
                                for i in old for j in old for k in old), -v)
        v = max(residues, key=score)
        order.append(v)
        residues.remove(v)
    assert order[0] == 1

    def expand(depth, marks, used):
        if depth == len(order):
            return marks
        r = order[depth]
        for a,b in combinations(range(r, modulus, p),2):
            if not depth and a != 1:
                break
            pair = min(b-a, modulus+a-b)
            if pair in used:
                continue
            new = {pair}
            for m in marks:
                for t in (a,b):
                    gap = abs(t-m)
                    new.add(min(gap,modulus-gap))
            if len(new)!=2*len(marks)+1 or not used.isdisjoint(new):
                continue
            result = expand(depth+1,marks+[a,b],used|new)
            if result:
                return result
        return None

    result = expand(0,[0],set())
    if result:
        assert Counter(x%p for x in result)==Counter(i*i%p for i in range(p))
        assert len({(x-y)%modulus for x in result for y in result if x!=y})==p*(p-1)
    return result


if __name__ == "__main__":
    for p in (3,5,7,11,13):
        print(p,solve(p),flush=True)
