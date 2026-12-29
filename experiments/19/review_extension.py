"""Independent exhaustive test for small complements of a long line."""
from itertools import combinations


def partitions(edges):
    if not edges:
        yield []
        return
    pair = min(edges)
    extra = sorted(set().union(*edges) - set(pair))
    for n in range(len(extra)+1):
        for pts in combinations(extra, n):
            line = sorted(pair+pts)
            used = set(combinations(line, 2))
            if used <= edges:
                for rest in partitions(edges-used):
                    yield [frozenset(line)]+rest


def fixed(blocks, k, m, used=()):
    # Index 0 is a trace disjoint from L. Color 0 belongs to L.
    if not blocks:
        yield used
        return
    b = blocks[0]
    for i in range(min(k,max((u for _,u,_ in used),default=0)+1)+1):
        if i and any(u == i and (p & b) for p,u,_ in used):
            continue
        for c in range(int(i>0),min(k+m-1,max((a for _,_,a in used),default=0)+1)+1):
            if any(c==a and ((p & b) or (i==u and i)) for p,u,a in used):
                continue
            yield from fixed(blocks[1:],k,m,used+((b,i,c),))


def extend(lines, k, m):
    rows = [set() for _ in range(k+1)]
    cols = [set() for _ in range(m)]
    todo = {(i,j) for i in range(1,k+1) for j in range(m)}
    palette = set(range(1,k+m))
    for points,i,c in lines:
        for j in points:
            if i:
                todo.remove((i,j))
                rows[i].add(c)
            cols[j].add(c)

    def search(todo):
        if not todo:
            return True
        i,j = max(todo,key=lambda p:len((rows[p[0]]|cols[p[1]]) & palette))
        for c in sorted(palette - rows[i] - cols[j]):
            rows[i].add(c)
            cols[j].add(c)
            if search(todo-{(i,j)}):
                return True
            rows[i].remove(c)
            cols[j].remove(c)
        return False

    return search(todo)


if __name__ == "__main__":
    for m in range(2,5):
        k = max(2,3*(m-1)//2)
        cases = 0
        for blocks in partitions(set(combinations(range(m), 2))):
            for precoloring in fixed(blocks, k, m):
                assert extend(precoloring, k, m), precoloring
                cases += 1
        print(m,k,cases)
