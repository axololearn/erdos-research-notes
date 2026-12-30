"""Verify the path intervals for five explicit pieces. No graph library needed."""

PIECES = [
    ('A7', 'FCptO', [2,2,2]),
    ('B7', 'FCZTO', [2,2,3]),
    ('A8', 'GCQbeW', [2,3,3]),
    ('B8', 'GCQeJo', [2,2,2]),
    ('F15', 'N?AA@AODAOP_KGGoGH?', [3,3,5]),
]


def decode(s):
    n = ord(s[0])-63
    assert 0 < n <= 62
    bits = ''.join(f'{ord(x)-63:06b}' for x in s[1:])
    assert len(bits) == ((n*(n-1)//2+5)//6)*6
    adj = [set() for _ in range(n)]
    k = 0
    for i in range(n):
        for j in range(i):
            if bits[k] == '1':
                adj[i].add(j)
                adj[j].add(i)
            k += 1
    assert '1' not in bits[k:]
    return adj


def distances(adj,x,y):
    def visit(i,seen):
        if i == y:
            yield len(seen)-1
            return
        for j in adj[i]-seen:
            yield from visit(j,seen|{j})
    return set(visit(x,{x}))


def main():
    if not __debug__:
        raise RuntimeError('Enable assertions')
    for name,g6,starts in PIECES:
        adj = decode(g6)
        n = len(adj)
        ports = [i for i,ns in enumerate(adj) if len(ns)==2]
        assert len(ports)==3 and all(len(a)>=2 for a in adj)
        pairs = []
        ss = []
        for x in ports:
            for y in ports:
                if x>=y:
                    continue
                lens = distances(adj,x,y)
                d = min(lens)
                assert lens == set(range(d,n))
                pairs.append((x,y,d))
                ss.append(min(2,n-2*(d+1)))
        assert sorted(d for x,y,d in pairs)==starts
        assert min(ss)>=-1
        assert n <= 7*min(3,sum(ss),3+2*min(ss))
        assert 3*(n+21) <= 29*(min(starts)+1)
        print(name, g6, pairs, 's', sorted(ss))


if __name__ == '__main__':
    main()
