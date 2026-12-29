"""Independent finite checks for notes/644/reserva-lineal.md.
All comparisons are exact integers. No external packages. This is not a proof.
"""
from itertools import product, combinations
from random import Random
from math import prod

def add(items):
    return tuple(map(sum,zip(*items)))

def poly(v):
    # Coefficients in increasing degree of product(v_j + epsilon).
    out = [1]
    for value in v:
        out = [a*value+b for a,b in zip(out+[0],[0]+out)]
    return tuple(out)

def maxima(lists, count):
    for use in combinations(range(len(lists)), count):
        for v in product(*(lists[i] for i in use)):
            t = add(v)
            yield poly(t), use, t

def check(lists):
    q = len(lists[0][0])
    _, chosen, t = max(maxima(lists,2*q-1))
    other = [L for i,L in enumerate(lists) if i not in chosen]
    for L in other:
        for w in L:
            # Taking epsilon to zero gives norm at most 1, including zero coordinates.
            assert all(x or not y for x,y in zip(t,w))
            den = prod(x or 1 for x in t)
            assert sum(den//(x or 1)*y for x,y in zip(t,w)) <= den
    whole = [tuple(2*(x+y) for x,y in zip(t,add(v))) for v in product(*other)]
    targets = [[add((x,y)) for x,y in zip(L,L)] + [add(L)] for L in other]
    tested = 0
    for pair in product(*targets):
        b = add(pair)
        assert any(all(x>=y for x,y in zip(total,b)) for total in whole)
        tested += 1
    return tested

def main():
    rng = Random(644)
    cases = samples = 0
    # One family of all two-option lists in dimension two; scale imbalance and
    # inactive coordinates included in the randomized tests below.
    d = ((0,0),(1,0),(0,1),(2,3))
    for lists in product(tuple(combinations(d,2)),repeat=5):
        samples += check(lists)
        cases += 1
    for q in (1,2,3,4):
        for _ in range(25):
            lists = [[tuple(rng.choice([0,0,1,3,7,10**8]) for _ in range(q))
                      for _ in range(2)] for _ in range(2*q+2)]
            samples += check(lists)
            cases += 1
    print("list systems",cases,"half-integral targets",samples)

if __name__ == "__main__":
    main()
