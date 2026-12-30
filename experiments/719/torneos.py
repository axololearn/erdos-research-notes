"""Small tournament tests used by Lopez, exhaustive up through six labels."""
from itertools import permutations, combinations

def check(condition):
    if not condition:
        raise ValueError("failed tournament test")


def arc(bits, i, j):
    if i > j:
        return 1 - arc(bits, j, i)
    return (bits >> (j*(j-1)//2 + i)) & 1


def project(bits, order, sink=None):
    # Reverse precisely the arcs crossing the original out-neighbours of sink.
    out = {x for x in order if sink is not None and arc(bits, sink, x)}
    return sum((arc(bits, x, y) ^ (x in out) ^ (y in out)) << (j*(j-1)//2+i)
               for i,j in combinations(range(5), 2)
               for x,y in [(order[i], order[j])])


def verify():
    orbits = [{project(bits, order) for order in permutations(range(5))}
              for bits in (66, 200)]
    check([len(x) for x in orbits] == [120,24])
    check(orbits[0].isdisjoint(orbits[1]))
    words = orbits[0] | orbits[1]
    rest = [tuple(x for x in range(6) if x!=s) for s in range(6)]
    histogram = [0,0,0]
    passed = 0
    for bits in range(1<<15):
        n = sum(project(bits, order) in words for order in rest)
        check(n<=2)
        histogram[n]+=1
        refs = {project(bits, order, s) in words for s,order in enumerate(rest)}
        check(len(refs)==1)
        passed += True in refs
    check(64*passed == 9*(1<<15))
    print("orbits, histogram of deletions, six-label accepts", 120,24,histogram,passed)


if __name__ == "__main__":
    verify()
