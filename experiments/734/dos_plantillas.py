"""Small exact tests for two-template cells. Pure Python, no dependencies.

The small witnesses use the two moment equations and shorter pulse lists
directly. They do not use the large-p asymptotic choices of parameters.
"""
from collections import Counter, deque
from itertools import combinations, product


def rounding(matrix, part, total):
    """Round part/total of the integer matrix while retaining its margins."""
    nl, nu = len(matrix), len(matrix[0])
    source, sink = nl+nu, nl+nu+1
    adj = [[] for _ in range(sink+1)]
    cap = {}

    def edge(i, j, value):
        adj[i].append(j)
        adj[j].append(i)
        cap[i,j], cap[j,i] = value, 0

    low = [[v*part//total for v in row] for row in matrix]
    goal = 0
    for i, row in enumerate(matrix):
        value, rem = divmod(sum(row)*part, total)
        assert rem == 0
        need = value-sum(low[i])
        goal += need
        edge(source, i, need)
        for j,v in enumerate(row):
            if v*part%total:
                edge(i, nl+j, 1)
    for j in range(nu):
        value, rem = divmod(sum(row[j] for row in matrix)*part, total)
        assert rem == 0
        edge(nl+j, sink, value-sum(row[j] for row in low))

    def push(i, flow):
        if i == sink:
            return flow
        while pos[i] < len(adj[i]):
            j = adj[i][pos[i]]
            if cap[i,j] and dist[j] == dist[i]+1:
                sent = push(j, min(flow,cap[i,j]))
                if sent:
                    cap[i,j] -= sent
                    cap[j,i] += sent
                    return sent
            pos[i] += 1
        return 0

    while goal:
        dist = [-1]*len(adj)
        dist[source] = 0
        queue = deque([source])
        while queue:
            i = queue.popleft()
            for j in adj[i]:
                if cap[i,j] and dist[j]<0:
                    dist[j] = dist[i]+1
                    queue.append(j)
        assert dist[sink] > 0
        pos = [0]*len(adj)
        while goal:
            sent = push(source,goal)
            if not sent:
                break
            goal -= sent
    for i in range(nl):
        for j in range(nu):
            low[i][j] += cap.get((nl+j,i),0)
    return low


def layers(matrix, count, initial=None):
    if count == 1:
        assert all(v in (0,1) for row in matrix for v in row)
        return [matrix]
    first = initial if initial and initial<count else count//2
    left = rounding(matrix,first,count)
    right = [[x-y for x,y in zip(a,b)] for a,b in zip(matrix,left)]
    return layers(left,first)+layers(right,count-first)


def small(p, M, z, pulse, retained, full_check, mode):
    K = range(p)
    b = p//10
    d = p+4*b
    c = (d-1)//2
    R = p*d
    W = 2*p*b
    t = [c-x for x in z]+[c+1+x for x in z]
    assert len(t)==2*p and sum(t)==R and sum(x*x for x in t)==p**3
    pulse = [sign*x for x in pulse for sign in (1,-1)]
    assert sum(v*v for v in pulse)==W and M*len(pulse)<=p
    delta = [[0]*p for _ in range(M)]
    rows = []
    for i in range(M):
        h = retained[i]
        delta[i][i*len(pulse):(i+1)*len(pulse)] = pulse
        T = [[x+v for v in delta[i]] for x in t]
        assert min(map(min,T)) >= 0 and max(map(max,T)) <= p
        data = layers(T,p,h)
        for B in data:
            assert list(map(sum,B))==t
            assert list(map(sum,zip(*B)))==[d+2*v for v in delta[i]]
        for l,u in product(range(2*p),K):
            assert sum(B[l][u] for B in data)==T[l][u]
            assert abs(p*sum(B[l][u] for B in data[:h])-h*T[l][u]) < p
        rows.append(data)
    nu = next(i for i in K if pow(i,(p-1)//2,p)==p-1)
    columns = [[],[]]
    size = Counter()
    slopes = Counter()
    load = {(i,x): [0]*M for i in range(M) for x in K}
    for l,u in product(range(2*p),K):
        e,j = divmod(l,p)
        a = j if mode=="original" else (j+u)%p
        pts = {}
        for i,x in load:
            if rows[i][x][l][u]:
                y = ((a+i)*(x-u)+e*i*i)%p
                w = ((1+e)*((x-u)**2+2*nu*i*a))%p
                pts[i,x] = (w,y) if mode=="swap" and e else (y,w)
        counts = Counter(i for i,x in pts)
        for i in range(M):
            slopes[i,a] += counts[i]*(counts[i]-1)
        for i,x in pts:
            for j in range(M):
                load[i,x][j] += counts[j]
        columns[e].append(pts)
        size[sum(x<retained[i] for i,x in pts)] += p*p
    for (i,x),values in load.items():
        assert all(v-(R-p*p+1)*(i==j)==p**3-(i==j) for j,v in enumerate(values))
    if mode=='permuted':
        assert all(v==p*p*(p-1) for v in slopes.values())
    print(mode,'p',p,'cells',M,'groups retained before partial points',retained,
          'size range',min(size),max(size),'loads checked',M*M*p)

    if full_check:
        pairs = Counter()
        for A,B in combinations(load,2):
            hits = Counter()
            for family in columns:
                diff = set()
                for col in family:
                    if A in col and B in col:
                        val = tuple((x-y)%p for x,y in zip(col[A],col[B]))
                        assert val not in diff
                        diff.add(val)
                hits.update(diff)
            pairs.update(hits.values())
            pairs[0] += p*p-len(hits)
        assert set(pairs)=={0,1,2} and pairs[0]==pairs[2]
        print('  Full family, different groups, label differences by multiplicity',dict(pairs))
    # All relative translations for a sample of pairs of columns.
    maximum = 0
    for A,B in product(columns[0][::17],columns[1][::19]):
        diff = Counter(tuple((x-y)%p for x,y in zip(A[key],B[key])) for key in A.keys()&B.keys())
        maximum = max(maximum,max(diff.values(),default=0))
    assert maximum<=4
    print('  Maximum intersection in sampled columns',maximum)


if __name__ == '__main__':
    for mode in ("original","permuted","swap"):
        small(31,2,[0,1,3,3,3]+[4]*26,[5,5,5,4,1,1],[31,31],True,mode)
        small(41,4,[0,1,2]+[5]*38,[7,7,7,4,1],[41,41,20,20],False,mode)
