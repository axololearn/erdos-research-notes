"""Complete short return table for a factor of pentagons."""
from itertools import product

OFFERS = ((1,), (2, 5), (3, 4))


def choices(types):
    return {sum(w) for w in product(*(OFFERS[t] for t in types))}


def hits(types):
    return sorted(y for y in choices(types) if y >= 4 and not (y & (y-1)))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    bad = []
    for m in range(2, 9):
        for q in range((m-1)//4, (m+1)//3+1):
            for d in (0, 1, 2):
                lengths = hits([1]*(m-1-q)+[2]*q+[d])
                print(m, q, d, lengths)
                if not lengths:
                    bad.append((m, q, d))
    assert bad == [(2,0,0), (3,0,1), (3,1,0), (5,1,1), (7,1,0)]
    for m in (2, 4, 6, 7, 8, 9):
        lo, hi = (0, m) if m <= 4 else ((m-1)//4, (m+2)//4+1)
        assert all(hits([2]*b+[1]*(m-b)) for b in range(lo, hi+1))
    for types in ['0112','011112','011122','011222','001122','112','022','11122','0111122']:
        assert hits(list(map(int, types)))
    print("survivors",bad)
