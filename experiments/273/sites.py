"""Compare exact residue intersections with left-aligned rows on the Perez targets."""
from collections import Counter
import csv
from hashlib import sha256
from math import gcd
from pathlib import Path
from sys import argv

cases, targets = map(Path, argv[1:])
if sha256(cases.read_bytes()).hexdigest() != 'd3afc5d14f63c0db3547e16acf752c66929e96ebc1f50037b63c33a3f69f8a88':
    raise ValueError("cases")
if sha256(targets.read_bytes()).hexdigest() != '84a485a747371292dd40e0bd43f9d124b32c4bb9425d1a9355e1cfc235d90660':
    raise ValueError("targets")
table = {int(c['once']): c for c in csv.DictReader(cases.read_text().splitlines())}

changes = Counter()
strict = gap = 0
for row in targets.read_text().splitlines():
    demand, index, a36, a72 = map(int, row.split()[1:])
    c = table[index]
    shift = 1 - int(c['a6'])
    base = {m:(int(c['a'+str(m)]) + shift) % m for m in (4,6,12,16,18)}
    base.update({36:a36,72:a72})
    free = [y for y in range(144) if all(y % m != z for m,z in base.items())]
    if sum(4 + (y - int(c['a10']) - shift) % 2 for y in free) != demand:
        raise ValueError("demand")
    better = False
    for t in range(6):
        region = [y for y in free if y % 6 == t]
        rows = sorted(Counter(y % 9 for y in region).values(), reverse=True)
        for d in range(2,145,2):
            if 144 % d:
                continue
            real = max(Counter(y % d for y in region).values(),default=0)
            upper = sum(min(16 // gcd(d,16),w) for w in rows[:9 // gcd(d,9)])
            if real > upper:
                raise ValueError("comparison")
            if real < upper:
                changes[d] += 1
                gap = max(gap, upper - real)
                better = True
    strict += better
print(strict, gap, sorted(changes.items()))
