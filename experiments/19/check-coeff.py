"""Independent integer expansion for the eleven cases with five 4-valent vertices."""
from collections import defaultdict
from itertools import combinations
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
import sys


def coefficient(slots, target):
    # Exponents are packed into three-bit fields. They never exceed four.
    terms = {0: 1}
    for v in slots:
        for i, j in combinations(v, 2):
            new = defaultdict(int)
            for mask, c in terms.items():
                if (mask >> (3*i)) & 7 < target[i]:
                    new[mask+(1 << (3*i))] -= c
                if (mask >> (3*j)) & 7 < target[j]:
                    new[mask+(1 << (3*j))] += c
            terms = {a:b for a,b in new.items() if b}
    return terms.get(sum(e << (3*i) for i,e in enumerate(target)), 0)


assert __debug__
code = Path(__file__).with_name("pairs.cpp").read_text()
original = "tries[z]++;return true;"
assert code.count(original) == 1
instrumented = code.replace(original, """
    cerr << coeff << ' ' << N << ' ' << ne;
    for(int t=0;t<ne;t++) cerr << ' ' << expo[t];
    for(int v=0;v<N;v++){
      cerr << ' ' << len[v];
      for(int j=0;j<len[v];j++) cerr << ' ' << adj[v][j].id;
    }
    cerr << '\\n';
    tries[z]++; return true;""")
with TemporaryDirectory() as path:
    exe = Path(path)/"control"
    run(["c++", "-std=c++20", "-O2", "-fsanitize=undefined", "-x", "c++", "-", "-o", exe],
        input=instrumented, text=True, check=True)
    graphs = run([sys.argv[1], "-qD4", "5", "6:8"], capture_output=True, check=True)
    test = run([exe,"5"], input=graphs.stdout, capture_output=True, check=True)
    assert test.stdout.strip() == b"5 12 9 4 11 8"
    assert len(test.stderr.splitlines()) == 11
    for line in test.stderr.splitlines():
        values = iter(map(int,line.split()))
        residue, n, m = next(values), next(values), next(values)
        target = [next(values) for _ in range(m)]
        slots = [[next(values) for _ in range(next(values))] for i in range(n)]
        assert next(values,None) is None
        assert sorted(sum(slots,[])) == sorted(list(range(m))*2)
        assert all(target[i] < 1+sum(len(q) for q in slots if i in q)//2 for i in range(m))
        c = coefficient(slots,target)
        print(c)
        assert c != 0 and c % (2**64) == residue
