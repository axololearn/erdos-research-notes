"""17-vertex obstruction to a uniform cover by cuts at ratio 3/4."""
g = (98688, 43012, 86018, 83984, 45064, 74816, 49696, 30721, 26113,
     72000, 39200, 1674, 1684, 434, 460, 1107, 557)
weights = (5,6,4,4,4,4,2,4,2,5,6,3,2,2,4,5,1,4,4,4,5,4,1,4,5,4,4,1,4,4,4,4,4,0,4,4,4,4,0)
n = len(g)
for i in range(n):
    assert not g[i] >> i & 1
    for j in range(i):
        assert g[i] >> j & 1 == g[j] >> i & 1
        assert bool(g[i] >> j & 1) != bool(g[i] & g[j])
edges = [(i,j) for i in range(n) for j in range(i) if g[i] >> j & 1]
assert len(edges) == len(weights)
def cost(mask):
    return sum(x for (i,j),x in zip(edges,weights)
               if ((mask >> i) ^ (mask >> j)) & 1 == 0)
print(len(edges),sum(weights),min(map(cost,range(1 << (n-1)))))
cuts = [(29227, 4), (1983, 8), (33726, 7), (9933, 14), (64033, 12), (15437, 2), (33708, 27), (17971, 10), (61995, 4), (9805, 8), (1727, 8), (14669, 4), (1535, 2), (39340, 2), (39404, 6), (37802, 8), (63525, 4), (1759, 12), (35764, 8), (59957, 4), (4459, 18), (1791, 16), (42700, 10), (64045, 22), (2421, 18), (34734, 1), (47437, 10), (34748, 1), (58893, 10), (18099, 10), (63529, 4), (27189, 4)]
assert all(0 <= mask < 1 << (n-1) and w > 0 for mask,w in cuts)
assert sum(w for _,w in cuts)==278
assert all(sum(w for mask,w in cuts if ((mask >> i) ^ (mask >> j)) & 1 == 0)
           <= 70 for i,j in edges)
assert min(map(cost,range(1 << (n-1))))==35 and sum(weights)==139
assert all(w >= 0 for w in weights)

import subprocess,sys
def row(graph):
    return ' '.join(map(str,(n,*graph)))+'\n'
def omitted(i,j):
    a=list(g)
    a[i] ^= 1 << j
    a[j] ^= 1 << i
    return row(a)
if len(sys.argv)>1:
    rows=[line for line in sys.stdin]
    assert rows.count(row(g))==1
    rows.remove(row(g))
    rows.extend(omitted(i,j) for (i,j),w in zip(edges,weights) if w>0)
    report=subprocess.run([sys.argv[1]],input=''.join(rows),text=True,check=True,
                          capture_output=True)
    print(report.stdout.strip())
    assert report.stdout==f'read {len(rows)} failures 0\n'
