"""Two colours of trajectories and the ordered rectangle count in a prime example."""
from collections import Counter, defaultdict
from itertools import permutations
from math import isqrt


def main():
    if not __debug__:
        raise RuntimeError("Run without -O to retain the checks")
    n, h, length, start_s, start_t = 1000, 1500, 101, 3, 5
    center = length // 2
    K = length // 10
    lines = []
    # columns at t, rows at s
    for base in [613, 643, 673, 739]:
        for offset in (0, 4):
            p = base + offset
            q = h - p
            x = start_s * offset + start_t * (base - 613)
            lines.append((p, q, x))
    steps = [r for p, q, x in lines for r in (p, q)]
    assert len(set(steps)) == len(steps)
    assert all(n//2 < r <= n and all(r % d for d in range(2, isqrt(r) + 1)) for r in steps)
    supports = {r: {x + k*r for k in range(-center, center+1)}
                for p, q, x in lines for r in (p, q)}
    union = set().union(*supports.values())
    assert max(union) - min(union) <= n * length
    times, ids = range(1, K+1), range(len(lines))
    Y = {(i, t): x-t*p for i, (p, q, x) in enumerate(lines) for t in times}
    Z = {(i, t): x+t*q for i, (p, q, x) in enumerate(lines) for t in times}
    assert all(Z[i, t] == Y[i, t] + t*h for i in ids for t in times)
    records = defaultdict(list)
    differences = Counter()
    for s in times:
        for i, ip in permutations(ids, 2):
            if Y[i, s] != Y[ip, s]:
                continue
            p, q, x = lines[i]
            pp, qp, xp = lines[ip]
            D = p-pp
            assert x-xp == s*D and qp-q == D
            differences[s, D] += 1
            for t in times:
                if s != t:
                    u, v = Y[i, t], Y[ip, t]
                    assert u-v == (s-t)*D
                    records[t, u, v, s, D].append((i, ip))
    rectangles = set()
    for (t, u, v, s, D), pairs in records.items():
        for (i, a), (b, c) in permutations(pairs, 2):
            assert lines[i][0]+lines[c][0] == lines[a][0]+lines[b][0]
            assert lines[i][2]+lines[c][2] == lines[a][2]+lines[b][2]
            for coord, table in enumerate((Y, Z)):
                vertices = [table[i, t], table[i, s], table[a, t], table[c, s]]
                assert len(set(vertices)) == 4
                for j, idx in enumerate((i, a, c, b)):
                    assert {vertices[j], vertices[(j+1) % 4]} <= supports[lines[idx][coord]]
            rectangles.add((s, t, i, a, b, c))
    direct = {(s, t, i, a, b, c) for s, t in permutations(times, 2)
              for i, a, b, c in permutations(ids, 4)
              if Y[i, t] == Y[b, t] and Y[a, t] == Y[c, t]
              and Y[i, s] == Y[a, s] and Y[b, s] == Y[c, s]}
    assert direct == rectangles
    multiplicities = Counter(map(len, records.values()))
    print("steps, union", len(steps), len(union))
    print("multiplicity histogram", sorted(multiplicities.items()))
    print("ordered rectangles", len(rectangles))
    print("most frequent (s, D)", differences.most_common(2))
    assert len(rectangles) == 48 and max(multiplicities) == 4


if __name__ == "__main__":
    main()
