"""Check the local and global spectra formulas in notes/84/dos.md."""
from itertools import combinations, product
from random import Random


def marks(length):
    yield ()
    for r in (0, 1):
        choices = range(r, length, 2)
        for k in range(1, len(choices) + 1):
            yield from combinations(choices, k)


def direct(paths, edge):
    graph = [set() for _ in range(2 + sum(p[0] for p in paths))]

    def link(i, j):
        graph[i].add(j)
        graph[j].add(i)

    if edge:
        link(0, 1)
    t = 2
    for length, a, b in paths:
        for j in range(1, length):
            link(t+j-1, t+j)
        for j in a:
            link(0, t+j)
        for j in b:
            link(1, t+j)
        t += length

    cycles = set()
    routes = set()

    def walk(start, here, mask, depth):
        for j in graph[here]:
            if j == start and depth >= 3:
                cycles.add(depth)
            if start == 0 and j == 1 and here != 1 and not mask & 2:
                routes.add(depth)
            if j > start and not mask & (1 << j):
                walk(start, j, mask | (1 << j), depth + 1)

    for start in range(len(graph)):
        walk(start, start, 1 << start, 1)
    return cycles, routes


def local(p):
    _, a, b = p
    segments = [(min(x, y), max(x, y)) for x in a for y in b]
    routes = {2+y-x for x, y in segments}
    cycles = {2+y-x for seq in [a, b] for x, y in combinations(seq, 2)}
    cycles |= {4+y-x+w-z for x, y in segments for z, w in segments if y < z}
    assert all(t % 2 == 0 for t in cycles)
    assert len({t % 2 for t in routes}) <= 1
    return frozenset(cycles), frozenset(routes)


def check(paths, edge):
    route_sets = [{1}] if edge else []
    cycles = set()
    for p in paths:
        c, r = local(p)
        cycles.update(c)
        route_sets.append(r)
    for s, t in combinations(route_sets, 2):
        cycles.update(x+y for x in s for y in t)
    routes = set().union(*route_sets)
    assert direct(paths, edge) == (cycles, routes), (paths, edge)
    even = {x for x in routes if x % 2 == 0}
    odd = routes - even
    assert {d for d in cycles if d % 2} == {x+y for x in even for y in odd}


def main():
    small = []
    total = 0
    for length in range(1, 13):
        paths = [(length, a, b) for a, b in product(marks(length), repeat=2)]
        if length <= 4:
            small.extend(paths)
        for p in paths:
            for edge in (True, False):
                check([p], edge)
        total += len(paths)
        print(length, len(paths), len(set(map(local, paths))))
    print("single path assignments", total)
    for p, q in product(small, repeat=2):
        for edge in (True, False):
            check([p, q], edge)
    print("ordered pairs", len(small)**2)
    random = Random(842)
    for _ in range(1000):
        paths = []
        for _ in range(random.randrange(3, 7)):
            length = random.randrange(1, 11)
            paths.append((length, *random.choices(list(marks(length)), k=2)))
        for edge in (True, False):
            check(paths, edge)
    print("sampled lists", 1000)


if __name__ == "__main__":
    main()
