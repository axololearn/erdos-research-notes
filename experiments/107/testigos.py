"""Count by the monotone chain hull test, independently of the cell sweep."""
from itertools import combinations
from pathlib import Path


def area(a, b, c):
    return (b[0]-a[0])*(c[1]-a[1]) - (b[1]-a[1])*(c[0]-a[0])


def chain(seq):
    h = []
    for p in seq:
        while len(h) >= 2 and area(h[-2], h[-1], p) < 0:
            h.pop()
        h.append(p)
    return len(h)


def count(points):
    assert len(set(points)) == len(points)
    assert all(area(a, b, c) for a, b, c in combinations(points, 3))
    nums = [0]*5
    supports = []
    # Shift the prefix length by the largest label in each convex 7-set.
    def search(current, rest):
        if len(current) == 7:
            start = max(0, max(i for _, i in current)-31)
            if start <= 2:
                supports.append(sorted(i+1 for _, i in current))
            for j in range(start, 5):
                nums[j] += 1
            return
        for i, item in enumerate(rest):
            nxt = current + [item]
            if len(nxt) >= 4:
                seq = [p for p, _ in nxt]
                if chain(seq)+chain(reversed(seq)) != len(seq)+2:
                    continue
            search(nxt, rest[i+1:])
    search([], sorted((p, i) for i, p in enumerate(points)))
    assert sorted(supports) == [[1, 2, 3, 4, 6, 7, 33], [24, 27, 29, 30, 31, 32, 34]]
    return nums


if __name__ == '__main__':
    assert __debug__
    src = Path(__file__).with_name('treinta-dos.txt')
    points = [tuple(map(int, line.split())) for line in src.read_text().splitlines()]
    assert len(points) == 32
    points.extend([(4939732816070519, 848408434402313),
                   (4948787708730163, 857198958265293)])
    points = [(500*x, 500*y) for x,y in points]
    points.extend([(24743938543596122*100, 857198958254609*500),
                   (617466602008815336*4, 424204217201153921)])
    nums = count(points)
    print(nums)
    assert nums == [0, 1, 2, 9, 20]
