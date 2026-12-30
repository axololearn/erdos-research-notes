"""Check all short words and double returns in the pentagon cover proof.

Python 3, no dependencies. The pieces are induced once C4 and C8 are
excluded. P is a pentagon, T is theta(2,3,3), H has three pentagons.
"""
from functools import cache
from itertools import permutations, product

EDGES = {
    'P': ['012340'],
    'T': ['axb', 'auvb', 'awzb'],
    'H': ['o1a', 'o2b', 'o3c', 'abca'],
}
PORTS = {'P': '01234', 'T': 'xuvwz', 'H': '123'}
COSTS = dict(S=(2, 5), L=(3, 4), M=(3, 4, 6, 7), A=(2, 5, 6),
             B=(3, 5, 6), C=(4, 5, 7))


def turn(piece, i, j):
    assert i != j
    if piece == 'P':
        return 'S' if (int(i) - int(j)) % 5 in (1, 4) else 'L'
    if piece == 'H' or 'x' in (i, j):
        return 'M'
    if i+j in ('uv', 'vu', 'wz', 'zw'):
        return 'A'
    if i+j in ('uw', 'wu', 'vz', 'zv'):
        return 'B'
    return 'C'


def paths(piece, i, j):
    neighbors = {v: set() for path in EDGES[piece] for v in path}
    for path in EDGES[piece]:
        for u, v in zip(path, path[1:]):
            neighbors[u].add(v)
            neighbors[v].add(u)
    assert set(PORTS[piece]) == {u for u in neighbors if len(neighbors[u]) == 2}

    def walk(path):
        if path[-1] == j:
            yield len(path)  # one external edge
        else:
            for u in neighbors[path[-1]].difference(path):
                yield from walk(path+u)
    return set(walk(i))


@cache
def sums(word):
    if not word:
        return {0}
    return {a+b for a in COSTS[word[0]] for b in sums(word[1:])}


def powers(word):
    return {n for n in sums(''.join(sorted(word))) if n >= 4 and n & (n-1) == 0}


def words(phase, length, prefix='', phases=()):
    # The first element is the current step. The last turn is free.
    last = length == 1
    opts = COSTS if last else ('LMB' if phase == 0 else 'SMA')
    # Three consecutive ordinary steps start just after a marked pentagon.
    if len(phases) >= 3 and all(phases[-3:]):
        opts = [t for t in opts if t in 'SL']
    # At distance three from the preceding mark the next mark forces T or H.
    if not last and phase == 0 and len(phases) >= 3 and phases[-3] == 0:
        opts = [t for t in opts if t in 'MB']
    for t in opts:
        if last:
            yield prefix+t
        else:
            for p in ([2, 3] if phase == 0 else [phase-1]):
                yield from words(p, length-1, prefix+t, phases+(phase,))


def short(phase):
    return {w for n in range(2, 9) for w in words(phase, n) if not powers(w)}


def options(phase):
    # representatives up to symmetries of the pieces
    for piece, i, pair in [
        ('P', '0', '23' if phase == 0 else '14'),
        ('T', 'x', 'uv'),
        ('T', 'u', 'xw' if phase == 0 else 'xv'),
        ('H', '1', '23'),
    ]:
        for j, k in permutations(pair):
            yield turn(piece, i, j), turn(piece, i, k), turn(piece, j, k)


def third(phase, a, b):
    m, n = len(a), len(b)
    if m > n or a[1:-1] != b[1:m-1]:
        return
    for x, y, z in options(phase):
        if (a[0], b[0]) != (x, y):
            continue
        for piece, vertices in PORTS.items():
            for i, j, k in permutations(vertices, 3):
                # i goes forward on the old path. j is the first return.
                # k is the second return, or the arrival from the older path.
                if turn(piece, i, j) == a[-1] and turn(piece, i, k) == b[m-1]:
                    yield z + turn(piece, j, k) + b[m:]


def main():
    if not __debug__:
        raise RuntimeError('Enable assertions')
    for piece, vertices in PORTS.items():
        for i, j in permutations(vertices, 2):
            c = set(COSTS[turn(piece, i, j)])
            assert c <= paths(piece, i, j)
            if piece != 'H':
                assert c == paths(piece, i, j)
    expected = [
        'LML BSSS LSSSS MSSSS LMMSLL LMSMLL LSMMLL',
        'SC AC MLL SBSS SLSSS SMSSS',
        'SC AC SSS SSBS SSLSS SSMSS',
        'SC AC SSS SSSLS',
    ]
    for phase in range(4):
        bad = short(phase)
        assert bad == set(expected[phase].split()), (phase, bad)
        print('Phase', phase, *sorted(bad, key=lambda w: (len(w), w)))
        for a, b in product(sorted(bad), repeat=2):
            extra = set(third(phase, a, b))
            if extra:
                assert all(powers(t) for t in extra), (a, b, extra)
                print(' ', a, b, *sorted(extra))


if __name__ == '__main__':
    main()
