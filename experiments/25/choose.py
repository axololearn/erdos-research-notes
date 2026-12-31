"""Check the adaptive choice bound without evaluating logarithms."""
from itertools import product
from math import prod


def check(dims, alphabet):
    x = list(product(*(range(p) for p in dims)))
    n = len(x)
    masks = list(product((False, True), repeat=len(dims)))
    classes = [[tuple(i for i, z in enumerate(x)
                      if all(not sel or z[j] == y[j] for j, sel in enumerate(s)))
                for s in masks] for y in x]
    sz = len(masks)
    # Clear denominators by multiplying all conditional means by n.
    laws = []
    for choices in product(range(sz), repeat=n):
        misses = [sum(not masks[i][j] for i in choices) for j in range(len(dims))]
        laws.append((choices, prod(b**b for b in misses), n**sum(misses)))
    count = 0
    for values in product(alphabet, repeat=n):
        h = [[(n // len(c)) * sum(values[i] for i in c) for c in row]
             for row in classes]
        num = prod(values) * n**n
        for choice, den, rhs in laws:
            assert num * den <= rhs * prod(row[i] for row, i in zip(h, choice))
            count += 1
    print('grid', dims, 'values', alphabet, 'pairs', count)


if __name__ == '__main__':
    check((2, 2), (1, 3, 101))
    check((2, 3), (1, 10001))
