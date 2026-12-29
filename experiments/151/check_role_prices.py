"""Audit roles.py independently. Supply fast6.dat and output of check_pair_roles."""
from collections import defaultdict
from itertools import combinations, combinations_with_replacement, permutations, product
import sys


def rows():
    a = tuple(range(4))
    traces = tuple(combinations(a, 2)) + tuple(combinations(a, 3))
    seen = set()
    for count in range(3, 9):
        for block in combinations_with_replacement(traces, count):
            weight = sum(len(x)-1 for x in block)
            if not 6 <= weight <= 8:
                continue
            signatures = {}
            for i in a:
                for j in a:
                    if i == j:
                        continue
                    hits = tuple(t for t in range(count) if {i, j} <= set(block[t]))
                    if not hits and not all(tuple(v for v in a if v != w) in block for w in (i, j)):
                        break
                    signatures[i, j] = hits
            if not all(len({signatures[h] for h in signatures if h[0] == i}) == 3 for i in a):
                continue
            for d in product(range(9-weight), repeat=4):
                z = 17+weight+sum(d)
                if z > 25:
                    continue
                singles = tuple(8-d[i]-sum(i in t for t in block) for i in a)
                if min(singles) < 0:
                    continue
                tag = min((tuple(sorted(sum(1 << p[i] for i in t) for t in block)),
                           tuple(d[p.index(i)] for i in a)) for p in permutations(a))
                if tag in seen:
                    continue
                seen.add(tag)
                yield z, weight, block, d, singles, ''.join(format(x,'x') for x in tag[0])


def read(path):
    data = defaultdict(list)
    with open(path) as f:
        for line in f:
            key, *args = line.split()
            data[key].append(tuple(map(int, args)))
    return data


def audit_critical(data, path):
    exact = {}
    for key in ('248','2248'):
        for deg, active, x, y, z, count, cost in data[key]:
            assert count == active + len(key)
            for d in range(max(deg, 3), 6):
                index = len(key), d, x, y, z
                exact[index] = min(exact.get(index, 1000), active+cost)
    with open(path) as f:
        tested = {tuple(map(int,line.split()[:-1])): int(line.split()[-1]) for line in f}
    assert exact == tested
    print('critical extrema',len(exact))


def solve(data):
    price = {31:95,32:104,33:118,34:129,35:140}
    maxima = defaultdict(list)
    num = examined = 0
    patterns = set()
    for z, weight, block, d, singles, key in rows():
        num += 1
        triples = sum(len(t)==3 for t in block)
        rhs = 14*z+16*weight+triples+sum((1+e)*b for e,b in zip(d,singles))
        size = [z+8-e for e in d]
        rhs -= sum(price[t] for t in size)
        minimum = 8*triples+sum((1+d[i])*max(0,5-sum(i in t for t in block)) for i in range(4))
        if minimum > rhs:
            continue
        examined += 1
        dp = {(0,0,0,0): 0}
        for i in range(4):
            # Canonical multiset relative to this anchor.
            def encode(seq):
                return ''.join(sorted(format(sum(2<<seq.index(j) for j in t if j!=i),'x')
                    for t in block if i in t))
            role, order = min((encode(p), p) for p in permutations([a for a in range(4) if a!=i]))
            patterns.add(role)
            following = {}
            for deg, active, x, y, w, vertices, cost in data[role]:
                if deg+size[i]>36 or vertices+d[i]>8:
                    continue
                for before, spent in dp.items():
                    after = list(before)
                    value = spent + cost + (1+d[i])*active
                    for j, increase in zip(order, (x,y,w)):
                        b = size[j]+before[j]
                        if b+increase>34:
                            break
                        value += price[b+increase]-price[b]-8*increase
                        after[j] += increase
                    else:
                        index = tuple(after)
                        following[index] = min(following.get(index,1000),value)
            dp = following
        if dp:
            maxima[z].append((rhs-min(dp.values()),key))
    print('profiles',num,examined,'roles',len(patterns))
    for z in sorted(maxima):
        print(z,sorted(maxima[z],reverse=True)[:4])


if __name__ == '__main__':
    data = read(sys.argv[1])
    audit_critical(data, sys.argv[2])
    solve(data)
