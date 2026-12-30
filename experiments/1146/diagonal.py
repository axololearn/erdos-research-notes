"""Enumerate dyadic/ternary triangles and check sampled sections exactly."""
from collections import defaultdict
from fractions import Fraction


def order2(m):
    return (m & -m).bit_length()-1


def triangles(a, H, M):
    # Each triangle corresponds to one rational, even with many witnessing pairs.
    S = set()
    detected = 0
    g = a
    d = 1
    for _ in range(M):
        for h in range(1, H+1):
            q = 1 << h
            m = (g + q//2)//q
            dist = abs(g - m*q)
            detected += (24*dist >= q)
            if 4*dist < q:
                S.add(Fraction(m*q, d))
        g *= 3
        d *= 3
    # y = -log_2 d. At integer t the condition -z<t means
    # 4 |a-xi| < 2^t. The section length is x-t-log_2 d.
    out = []
    for v in S:
        x = min(H, order2(v.numerator)) if v else H
        d = v.denominator
        c = 4*abs(a*d - v.numerator)
        assert 0 < c < (1 << x)
        out.append((x, d, c))
    return out, detected


def check(T):
    samples = defaultdict(list)
    for x, d, c in T:
        for t in range(c.bit_length() - d.bit_length(), x + 1):
            if t >= 0:
                inside = c < d << t
            else:
                inside = c << -t < d
            if inside and x > t and 1 << (x-t) >= 2*d:
                samples[t].append((x, d))
    # For successive intervals starting at -x and -y we need
    # -log_2 d - t <= -y. As d>=1, y<=t is automatic.
    for t, row in samples.items():
        row.sort(reverse=True)
        for (x, d), (y, _) in zip(row, row[1:]):
            assert x > y
            assert y <= t or 1 << (y-t) <= d
    return sum(map(len, samples.values()))


for H in range(2, 12):
    M = 2*H
    cases = [triangles(a, H, M) for a in range(1, 2**H, 2)]
    print('H', H, 'M', M, 'odd', len(cases), 'min F', min(f for _, f in cases),
          'triangles', sum(len(T) for T, _ in cases),
          'section incidences', sum(check(T) for T, _ in cases))
