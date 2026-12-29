"""Independent search for signed squares of order 28 with a non-involution."""

from collections import Counter
from itertools import product
from math import gcd

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def diagonal(length):
    """I plus the alternating sum of the powers of the normalized cycle."""
    matrix = []
    for i in range(length):
        row = [0] * length
        row[i] = 1
        current = 1
        for shift in range(1, length):
            if i + shift == length and not length % 2:
                current = -current
            row[(i + shift) % length] = current
            current = -current
        matrix.append(row)
    return matrix


def choices(height, width, reduce):
    g = gcd(height, width)
    seen = set()
    for seed in product([1, -1], repeat=g):
        if seed in seen:
            continue
        seq = list(seed)
        while len(seq) < height + width:
            seq.extend([(-1)**(g + 1) * x for x in seq[-g:]])
        if reduce:
            for t in range(g):
                seen.add(tuple(seq[t:t + g]))
                seen.add(tuple(-x for x in seq[t:t + g]))
        yield [seq[i:i + width] for i in range(height)]


def count_permutations(H):
    def search(pos):
        if not pos:
            return 1
        row = min(pos, key=lambda j: len(pos[j]))
        total = 0
        for col in pos[row]:
            rem = {}
            for b in pos:
                if b == row:
                    continue
                rem[b] = [d for d in pos[b] if d != col and
                          H[row][col] * H[row][d] * H[b][col] * H[b][d] < 0]
                if not rem[b]:
                    break
            else:
                total += search(rem)
        return total
    return search({r: [c for c in range(28) if c != r] for r in range(28)})


def check(lengths):
    assert sum(lengths) == 28
    hist = Counter()
    k = len(lengths)
    H = [[0]*28 for _ in range(28)]
    starts = [sum(lengths[:i]) for i in range(k + 1)]
    for i, length in enumerate(lengths):
        for y, row in enumerate(diagonal(length)):
            H[starts[i] + y][starts[i]:starts[i + 1]] = row

    def orthogonal(r):
        return all(sum(x*y for x, y in zip(H[r], H[z])) == 0 for z in range(r))

    def search(i):
        if i == k:
            hist[count_permutations(H)] += 1
            return
        opts = [list(choices(lengths[i], lengths[j], i == 0))
                for j in range(i + 1, k)]
        for blocks in product(*opts):
            if i == 0 and any(a > b for a, b, m, n in
                              zip(blocks, blocks[1:], lengths[1:], lengths[2:])
                              if m == n):
                continue
            r = starts[i]
            H[r][starts[i + 1]:] = sum((b[0] for b in blocks), [])
            if not orthogonal(r):
                continue
            for j, B in enumerate(blocks, i + 1):
                for t, w in enumerate(B):
                    H[r + t][starts[j]:starts[j + 1]] = w
                for t, w in enumerate(zip(*B)):
                    H[starts[j] + t][r:starts[i + 1]] = [-z for z in w]
            if all(orthogonal(t) for t in range(r + 1, starts[i + 1])):
                search(i + 1)
    search(0)
    print(lengths, hist, flush=True)
    return hist


if __name__ == "__main__":
    assert check([7]*4) == {1: 14, 8: 14}
    assert check([6]*4 + [2]*2) == {8: 48}
    assert not check([6]*2 + [2]*8)
    assert not check([5]*2 + [3]*6)
