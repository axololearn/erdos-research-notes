"""Independent enumeration of ordered blocks in three bands, Python 3."""
from itertools import product

scales = (3, 4, 6)
empty = ((), (), ())


def options(d):
    for word in product((True, False), repeat=d):
        yield tuple(idx for idx, take in enumerate(word) if take)


def credit(cols):
    return sum(map(len, cols)) + len(cols[1])


def ok(cols):
    for a, b in ((0, 2), (1, 2), (0, 1)):
        lhs, rhs = cols[a], cols[b]
        dx, dy = scales[a], scales[b]
        for i in range(1, len(lhs)+1):
            j, rem = divmod(i*dx, dy)
            if rem or j > len(rhs):
                continue
            sums = {sum(lhs[k:k+i]) for k in range(len(lhs)-i+1)}
            for k in range(len(rhs)-j+1):
                if sum(rhs[k:k+j]) in sums:
                    return False
    return True


def count(steps, target=3, denom=2):
    blocks = [x for x in product(*(options(d) for d in scales)) if ok(x)]
    states = [empty]
    print(0, len(states))
    for z in range(steps):
        pieces = [(credit(row), tuple(tuple(z*d+i for i in col)
                   for d, col in zip(scales, row))) for row in blocks]
        nxt = []
        for old in states:
            need = (14*denom-target)*(z+1) - denom*credit(old)
            for val, row in pieces:
                if denom*val <= need:
                    continue
                new = tuple(x+y for x, y in zip(old, row))
                if ok(new):
                    nxt.append(new)
        states = nxt
        print(z+1, len(states))
    return len(states)


if __name__ == "__main__" and (count(8) or count(11, 17, 11)):
    raise ArithmeticError("unexpected admissible triples")
