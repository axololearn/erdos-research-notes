"""All one-class systems on some tiny common periods. Python 3.10+."""
from itertools import combinations_with_replacement, product
from math import gcd, lcm


def mask(m, q, a):
    return sum(1 << b for b in range(a, m, q))


def test(qs, s):
    m = lcm(*qs)
    opts = {}
    for residues in product(*(range(-1, q) for q in qs)):
        tag = tuple(q for q, a in zip(qs, residues) if a >= 0)
        bits = 0
        for q, a in zip(qs, residues):
            if a >= 0:
                bits |= mask(m, q, a)
        opts.setdefault(tag, set()).add(bits)
    count = 0
    strict = 0
    pairs = 0
    for tags in combinations_with_replacement(opts, s):
        # It suffices to compare to simultaneous centering at 0,...,s-1.
        common = (1 << m) - 1
        for shift, tag in enumerate(tags):
            centered = 0
            for q in tag:
                centered |= mask(m, q, shift % q)
            common &= centered
        c = common.bit_count()
        coprime = [row for row in product(*tags)
                   if all(gcd(q, r) == 1 for i, q in enumerate(row) for r in row[:i])]
        # Exact independent count, including repeated possible witnesses.
        ok = sum(any(all(x % q == 0 for q, x in zip(row, y)) for row in coprime)
                 for y in product(range(m), repeat=s)) if coprime else 0
        assert ok <= m**(s-1) * c
        strict += int(ok < m**(s-1) * c)
        count += 1
        level = {(1 << m) - 1}
        for tag in tags:
            level = {x & y for x in level for y in opts[tag]}
        assert min(v.bit_count() for v in level) == c
        pairs += len(level)
    print(qs, 'systems per test', s, 'list multisets', count, 'distinct intersections per multiset summed', pairs, 'strict comparisons', strict)


if __name__ == '__main__':
    test((2, 3, 4, 6), 2)
    test((3, 5, 15), 3)
