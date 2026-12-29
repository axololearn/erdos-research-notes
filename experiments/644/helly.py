"""Exact finite checks for the selection in contraccion.md, not an asymptotic proof."""
from collections import Counter
from functools import cache
from itertools import combinations
from math import ceil, log


def submasks(bits):
    while bits:
        yield bits
        bits &= bits - 1


def factors(bits):
    for rest in submasks(bits):
        yield rest & -rest


def intersection(universe, rows):
    for row in rows:
        universe &= row
    return universe


def transversal(universe, rows):
    rows = tuple(rows)
    for t in range(universe.bit_count() + 1):
        for chosen in combinations(factors(universe), t):
            hit = sum(chosen)
            if all(hit & row for row in rows):
                return t
    raise ValueError("empty row")


@cache
def helly(universe, rows):
    """Largest size of a minimal empty subfamily. Include the vacuous case."""
    if intersection(universe, rows):
        return 1
    children = [rows[:i]+rows[i+1:] for i in range(len(rows))]
    if all(intersection(universe, child) for child in children):
        return len(rows)
    return max(helly(universe, child) for child in children)


@cache
def local(universe, rows):
    if len(rows) <= 7:
        return transversal(universe, rows) <= 2
    return all(local(universe, test) for test in combinations(rows, 7))


def antichains(candidates, prefix=()):
    if prefix:
        yield prefix
    for i, row in enumerate(candidates):
        other = tuple(r for r in candidates[i+1:] if r & row not in (row, r))
        yield from antichains(other, prefix + (row,))


def finite_checks(universe, families):
    totals = Counter()
    m = universe.bit_count()
    for rows in families:
        totals["families"] += 1
        h = helly(universe, rows)
        b = transversal(universe, rows)
        if b >= 2:
            allowed = rows
            current = universe
            for _ in range(ceil(h * log(2*m/b))):
                chosen = min(allowed, key=lambda row: (row & current).bit_count())
                narrowed = current & chosen
                assert h*narrowed.bit_count() <= (h-1)*current.bit_count()
                current = narrowed
                if 2*current.bit_count() <= b:
                    break
            assert 2*current.bit_count() <= b
            assert any(not current & row for row in allowed)
            totals["shrink"] += 1
        if not local(universe, rows):
            continue
        totals["P7"] += 1
        if b >= 3:
            totals[f"P7,b>=3,h={h}"] += 1
        for base in rows:
            traces = tuple(sorted({base & e for e in rows if base & e}))
            assert helly(base, traces) <= h
            if h <= 3:
                small = tuple(e for e in rows if 3*(base & e).bit_count() < b-1)
                assert intersection(universe, small)
            large = tuple(e for e in rows if 5*(base & e).bit_count() >= b)
            if 5*transversal(universe, large) >= b:
                continue
            rem = tuple(e for e in rows if e not in large)
            empty = next((c for i in (2, 3) for c in combinations(rem, i)
                          if not intersection(universe, c)), ())
            banned = 0
            for e in empty:
                banned |= base & e
            rem = tuple(e for e in rem if not banned & e)
            assert 5*transversal(universe, rem) > b
            assert all(intersection(universe, c)
                       for i in (2, 3) for c in combinations(rem, i))
            assert all(5*(x & y).bit_count() > b for x in rem for y in rem)
            totals["second branch"] += 1
    print(m, sorted(totals.items()))
    return totals


def cycle(n):
    independent = {a for a in range(1 << n)
                   if not (a & ((a << 1) | (a >> (n-1))))}
    maximal = sorted(a for a in independent
                     if all((a | (1 << i)) not in independent
                            for i in range(n) if not a >> i & 1))
    rows = tuple(sorted(sum(1 << j for j, s in enumerate(maximal) if s >> i & 1)
                        for i in range(n)))
    return (1 << len(maximal))-1, rows


def test_second_branch():
    # V has 31 points. H consists of B, C and all 26-subsets of V.
    # The latter cost exactly six and B,C add one. Thus T=7.
    base, c = 3, 1
    v = (1 << 33)-4
    hit = sum(1 << i for i in range(2, 8))
    assert hit.bit_count() == 6 and hit & v == hit
    assert c & base == c and not base & v
    assert 5 * base.bit_count() >= 7 > 5 * c.bit_count()
    assert 5 * 1 < 7  # Only B is large. Its family costs one.
    # Every five points of V are missed, and the six fixed points hit all rows.
    # With B or C present any six rows on V meet, giving P7.
    # Seven rows on V need at most two points by first treating six of them.
    assert 6*5 < v.bit_count()
    count = 0
    for lost in combinations(factors(v), 5):
        absence = sum(lost)
        row = v ^ absence
        assert row.bit_count() == 26 and not row & absence and row & hit
        assert not row & c and not row & base
        # The first empty pair C,row has trace union C. Every V-row avoids C.
        assert (row | c) & base == c
        count += 1
    assert count == 169911 and 5*6 > 7
    print("T=7, second branch with an empty pair,", count, "surviving rows")


def main():
    all4 = tuple(range(1, 16))
    families4 = (fam for s in range(1, 16) for fam in combinations(all4, s))
    assert finite_checks(15, families4)["families"] == 32767
    totals = finite_checks(31, antichains(tuple(range(1, 32))))
    assert totals["families"] == 7579
    # The full family of triples on five points needs all ten rows to violate P7.
    triples = tuple(e for e in range(32) if e.bit_count() == 3)
    assert local(31, triples)
    assert (transversal(31, triples), helly(31, triples)) == (3, 4)
    # Site reference: the nine-cycle construction from the Plasma Helly notes.
    test_second_branch()
    universe, rows = cycle(9)
    assert universe.bit_count() == 12 and {e.bit_count() for e in rows} == {5}
    assert finite_checks(universe, [rows])["P7,b>=3,h=2"] == 1


if __name__ == "__main__":
    main()

