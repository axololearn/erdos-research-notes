"""One exterior witness with no chain restriction. Adapted from orejas.py for notes/107/tres-bloques.md."""

from itertools import combinations as C, product
import sys

size=int(sys.argv[1]) if len(sys.argv)>1 else 25
assert size in (23,24,25)
loss=27-size

n, m, d = size+2, 5, 2

# Each pair has two monotone lower bounds on the chain lengths.
E = []
V = {}


def x(*t):
    if t not in V:
        V[t] = len(V) + 1
    return V[t]


def row(i, j, u, k):
    return x("r", i, j, u, k)


for i, j in C(range(n), 2):
    for u in [0, 1]:
        E.extend([[row(i, j, u, 1)], [-row(i, j, u, m)]])
        for k in range(2, m):
            E.append([-row(i, j, u, k), row(i, j, u, k - 1)])
    for k in range(1, m + 1):
        E.append([-row(i, j, 0, k), -row(i, j, 1, m + 1 - k)])
for i, j, k in C(range(n), 3):
    for u in [0, 1]:
        for r in range(1, m):
            E.append([(2 * u - 1) * x(i, j, k), -row(j, k, u, r), row(i, j, u, r + 1)])


# The common cup to the left.
def f(i, j, k):
    return x("f", i, j, k)


for i, j in C(range(n), 2):
    E.extend([[f(i, j, 1)], [-f(i, j, m)]])
    for z in range(1, m):
        E.extend(
            [
                [-f(i, j, z + 1), f(i, j, z)],
                [-row(i, j, 0, z), -f(i, j, m + 1 - z)],
                [-row(i, j, 1, z), f(i, j, z)],
            ]
        )
for i, j, k in C(range(n), 3):
    for z in range(2, m):
        o = x(i, j, k)
        a, b, c = f(i, j, z), f(i, k, z), f(j, k, z)
        for t, r, h in C((a, b, c, o), 3):
            E.extend([[t, -r, h], [-t, r, -h]])
for i, j, k in C(range(n), 3):
    for u in [0, 1]:
        o = (2 * u - 1) * x(i, j, k)
        for r in range(2, m):
            E.extend(
                [
                    [o, -row(j, k, u, r), row(i, k, u, r)],
                    [-o, -row(i, k, u, r), row(j, k, u, r)],
                ]
            )

# Sign sequences and paths between fixed endpoints.
for q in C(range(n), 4):
    w = [x(*t) for t in C(q, 3)]
    for a, b, c in C(w, 3):
        E.extend([[a, -b, c], [-a, b, -c]])
for i, j in C(range(n), 2):
    for u in [0, 1]:
        for r in range(1, m):
            t = x("chain", i, j, u, r)
            if j - i < r:
                E.append([-t])
            else:
                E.append([-t, row(i, j, u, 1)])
                for chain in C(range(i + 1, j), r - 1):
                    p = (i, *chain, j)
                    E.append(
                        [t]
                        + [(2 * u - 1) * x(a, b, c) for a, b, c in zip(p, p[1:], p[2:])]
                    )
    for r in range(3, m):
        E.append([-x("chain", i, j, 0, r), -x("chain", i, j, 1, m + 2 - r)])

# All interior points in the second ear as well.
for i in range(n - 1):
    E.append([f(i, n - 1, m - 1)])

# Downsets of the triangle of ranks on increasing pairs.
cells = [(u, v) for u in range(1, m - 1) for v in range(1, m - u)]
T = [
    t
    for t in product(*(range(m - k) for k in range(1, m - 1)))
    if all(a >= b for a, b in zip(t, t[1:]))
]


def y(i, j):
    return x(i, j, n - 1)


def h(i, u, v):
    return x("shape", i, u, v)


for i in range(n - 1):
    for u, v in cells:
        if u > 1:
            E.append([-h(i, u, v), h(i, u - 1, v)])
        if v > 1:
            E.append([-h(i, u, v), h(i, u, v - 1)])
    E.append([x("T", i, t) for t in T])
    for t in T:
        z = x("T", i, t)
        for u, v in cells:
            E.append([-z, h(i, u, v) if t[u - 1] >= v else -h(i, u, v)])
for i, j in C(range(n - 1), 2):
    for u, v in cells:
        E.append([-y(i, j), -row(i, j, 0, u + 1), -row(i, j, 1, v), h(i, u, v)])
        E.append([-y(i, j), row(i, j, 0, u + 2), row(i, j, 1, v + 1), -h(j, u, v)])
    for t in T:
        for q in T:
            if all(a <= b for a, b in zip(t, q)):
                E.append([-x("T", i, t), -x("T", j, q), -y(i, j)])


I=range(1,n-1)
for j in I:E.append([-y(0,j)])
def B(i,b):return x('B',i,b)
for i in I:
 E.append([B(i,b) for b in (1,2,3)])
 for b in range(1,4):
  E.append([-B(i,b)]+[row(i,j,1,b) for j in range(i+1,n)])
  for j in range(i+1,n):E.append([-B(i,b),-row(i,j,1,b+1)])
  for t in T:
   if t[0]>b:E.append([-B(i,b),-x("T",i,t)])
for i,j in C(I,2):
 for a in (1,2,3):
  for b in range(a,4):E.append([y(i,j),-B(i,a),-B(j,b)])
missing=[]
for t in T:
 for b in range(max(t[0],1),4):
  A=[]
  for i in I:
   v=x('stage',i,t,b)
   z=x('T',i,t)
   E.extend([[-v,z],[-v,B(i,b)],[v,-B(i,b),-z]])
   for r in A:E.append([-r,-v])
   A.append(v)
  w=x("abs",t,b)
  E.append([w]+A)
  missing.append(w)
for i,z in enumerate(missing):
 for k in range(min(i,loss)+1):
  g=([ -x('sum',i-1,k)] if k else [])
  if k:E.append(g+[x("sum",i,k)])
  E.append(g+[-z]+([x("sum",i,k+1)]if k<loss else []))
# Rank dependencies sharpened.
for i in I:
 for j in range(i+1,n):
  for u in [0,1]:
   for r in range(2,5):
    L=[-row(i,j,u,r)]
    for k in range(j+1,n):
     v=x("step",i,j,k,u,r)
     E.append([-v,row(j,k,u,r-1)]);E.append([-v,(1-2*u)*x(i,j,k)]);L.append(v)
    E.append(L)
 for u,v in cells:
  L=[-h(i,u,v)]
  for j in range(i+1,n-1):
   q=x('g',i,j,u,v)
   E.append([-q,y(i,j)])
   E.append([-q,row(i,j,0,u+1)])
   E.append([-q,row(i,j,1,v)])
   L.append(q)
  E.append(L)
for i,j in C(I,2):
 E.extend([[y(i,j),-h(j,1,3)],[y(i,j),-h(i,3,1),-B(j,2),h(j,1,2)]])
 for k in range(j+1,n-1):
  E.extend([[y(i,j),y(j,k),-h(i,3,1)],[y(i,j),y(j,k),B(k,1)],[y(i,j),y(j,k),B(j,2)],[y(i,j),y(j,k),B(i,3)]])
for j in I:
 E.append([-B(j,3),h(j,1,3)]+[-y(j,k) for k in range(j+1,n-1)])
 E.append([-B(j,2),h(j,1,2)]+[-y(j,k) for k in range(j+1,n-1)])
E.append([x('stage',i,t,3) for t in T if t[2] for i in I])
print("p cnf",len(V),len(E))
for r in E:print(*r,0)
