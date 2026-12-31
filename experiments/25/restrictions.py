"""Exact finite tests for the weighted restriction argument. Standard library."""
from itertools import combinations, product
from fractions import Fraction as F

bits = (0, 1)
cube = list(product(bits, repeat=2))
grid = list(product(bits, range(3)))


def transfer():
    for values in product(bits, repeat=len(grid)):
        f = dict(zip(grid, values))
        mean = F(sum(values), len(grid))
        e = {(0, 0): mean**2}
        for index, flag in enumerate(((1, 0), (0, 1))):
            total = 0
            for d in sorted({x[index] for x in grid}):
                row = [f[x] for x in grid if x[index] == d]
                total += len(row)*(F(sum(row), len(row)) - mean)**2
            e[flag] = total / len(grid)
        e[(1, 1)] = mean-sum(e.values())
        observed = dict.fromkeys(cube, 0)
        for a, b in product(grid, repeat=2):
            for i, j in cube:
                observed[i, j] += sum(
                    (-1)**(i*x+j*y)*f[(a, b)[x][0], (a, b)[y][1]]
                    for x, y in cube)**2
        for i, j in cube:
            target = sum(e[u, v]/2**(u+v) for u, v in cube if u >= i and v >= j)
            assert F(observed[i, j], 16*len(grid)**2) == target
    return 2**len(grid)*len(cube)


def first(terms, pattern):
    return next((term for term in terms if all(
        pattern[k] in (-1, value) for k, value in term)), None)


def paths(terms, pattern):
    term = first(terms, pattern)
    if not term:
        yield []
        return
    free = [k for k, _ in term if pattern[k] == -1]
    if not free:
        yield []
        return
    for answer in product(bits, repeat=len(free)):
        child = pattern[:]
        for k, x in zip(free, answer):
            child[k] = x
        for after in paths(terms, child):
            yield [(term, free, answer)] + after


def check_decoder(terms, pattern, path):
    mod = pattern[:]
    aux = []
    for term, free, answer in path:
        positions = [j for j, (k, x) in enumerate(term) if k in free]
        aux.append((positions, answer))
        for j in positions:
            k, x = term[j]
            mod[k] = x
    decoded = mod[:]
    for positions, answer in aux:
        term = first(terms, mod)
        assert term and all(mod[k] == x for k, x in term)
        for j, y in zip(positions, answer):
            k, _ = term[j]
            mod[k] = y
            decoded[k] = -1
    assert decoded == pattern


def decoding():
    states = list(product((-1, *bits), repeat=3))
    pool = [tuple((k, x) for k, x in enumerate(t) if x != -1) for t in states[1:]]
    count = 0
    for terms in combinations(pool, 3):
        for state in states:
            for path in paths(terms, list(state)):
                for n in range(1, len(path)+1):
                    check_decoder(terms, list(state), path[:n])
                    count += 1
    return count


if __name__ == '__main__':
    print('bits', transfer(), 'decoded', decoding())
