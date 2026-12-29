"""Finite checks for ordered transversals and the coupling examples."""
from itertools import combinations, permutations, product
from fractions import Fraction

if not __debug__:
    raise RuntimeError("Please enable assertions")


def masks(vertices, k):
    return [sum(1 << x for x in sub) for sub in combinations(vertices, k)]


def blockers(edges, n):
    hit = [s for s in range(1 << n) if all(s & a for a in edges)]
    return [s for s in hit if not any(t & s == t and s != t for t in hit)]


def increasing_length(ts, order):
    # Extension must touch a transversal that none of the previous points touched.
    states = {0}
    for point in order:
        bit = 1 << point
        states |= {a | bit for a in states if any(s & bit and not s & a for s in ts)}
    return max(a.bit_count() for a in states)


def local(H, n):
    return all(any(all(a & pair for a in rows) for pair in masks(range(n), 2))
               for rows in combinations(H, min(7, len(H))))


def verify_small():
    # Every nonempty uniform family on 5 named points for ranks 2 and 3.
    n = 5
    orders = list(permutations(range(n)))
    for k in (2, 3):
        possible = masks(range(n), k)
        total = separate = shifted = 0
        for h in range(1, 1 << len(possible)):
            H = [e for j, e in enumerate(possible) if h >> j & 1]
            if not local(H, n):
                continue
            total += 1
            ts = blockers(H, n)
            t = min(s.bit_count() for s in ts)
            gs = [increasing_length(ts, pi) for pi in orders]
            assert min(gs) >= k
            assert 4*t <= 3*max(gs)+9 and 4*t <= 3*min(gs)+16
            separate += min(gs) < max(gs)
            for pi, g in zip(orders, gs):
                if all(a ^ (1 << i) ^ (1 << j) in H
                       for a in H for i, j in combinations(pi, 2)
                       if not (a >> i & 1) and (a >> j & 1)):
                    shifted += 1
                    assert g == k
        print("n=5 rank", k, "P7 families", total, "g differs from g-star", separate,
              "shifted orders across all families", shifted)


def affine():
    # r=3, two groups. Each local matching in the second group consists of
    # all three parallel lines of a given slope in the affine plane over F3.
    slopes = {i:[{(x, (i*x+b) % 3) for x in range(3)} for b in range(3)]
              for i in range(3)}
    actual = [line | {i} for i, lines in slopes.items() for line in lines]
    assert all(a & b for a, b in combinations(actual, 2))
    for i, lines in slopes.items():
        assert all(not a & b for a, b in combinations(lines, 2))
        assert all(line | {i} in actual for line in lines)
    virtual = [{i, 3+i} for i in range(3)]
    assert all(not a & b for a, b in combinations(virtual, 2))
    # Uniform injections {0,1} -> {0,1,2} satisfy the non-strict version.
    injections = list(permutations(range(3), 2))
    assert all(Fraction(sum(x in p for p in injections), len(injections)) == Fraction(2,3)
               for x in range(3))
    print("r=3: 9 intersecting sets, 3 disjoint virtual pairs, marginal 2/3")


def common_matching():
    # At most 7 prefixes, eight labels. Each prefix forbids one letter.
    # Every prescribed 7-tuple of labels and seven forbidden letters can be
    # handled by a single shift modulo eight. Check all offset sets.
    for bad in range(1 << 8):
        if bad.bit_count() > 7:
            continue
        assert any(not (bad >> j & 1) for j in range(8))
    # With b=4 and r=3, check every tuple and every possible forbidden letter.
    examples = 0
    for requested in product(range(4), repeat=3):
        for forbidden in product(range(4), repeat=3):
            assert any(all((x+z) % 4 != f for x, f in zip(requested, forbidden))
                       for z in range(4))
            examples += 1
    print("common shifts tested on", examples, "ordered triples")


if __name__ == "__main__":
    verify_small()
    affine()
    common_matching()
