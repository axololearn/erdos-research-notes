"""Short even returns for paths with hexagonal turns. Python 3."""
from itertools import product


def avoid(word):
    if (word.count(2) + word.count(0)) % 2:
        return False  # consider only even lifts
    total = {0}
    for a in word:
        total = {v+c for v in total for c in ((a+1, 7-a) if a else (1,))}
    return all(z & (z-1) for z in total)


def bad(fixed, free, zero=False):
    # n scheduled turns, fixed extra turns and free turns in any order
    out = set()
    for n in range(24):
        if n+len(fixed)+free < 5:
            continue
        for k in range(n//4, min(n,(n+2)//2)+1):
            for z in product(range(0 if zero else 1,4), repeat=free):
                if avoid([1]*(n-k) + [2]*k + list(fixed) + list(z)):
                    out.add(n+1)
    return out


def check(zero):
    if not __debug__:
        raise RuntimeError('Enable assertions')
    assert not bad([],1,zero)
    twin = bad([2],2,zero)
    mixed = bad([1],2,zero) | bad([3],2,zero)
    later = set().union(*(bad([i,j],2,zero) for i in [1,3] for j in [1,2]))
    assert twin == {4,10}
    assert mixed == ({3,4,5,10} if zero else {3,4,10})
    assert later == {2,3,4,9,21}
    print('Single return, no allowed failure')
    for opts in (mixed,later):
        checked = 0
        for x,y in product(twin, repeat=2):
            for z in opts:
                for r in (z,-z):
                    assert not {abs(r), abs(r+y), abs(x-r), abs(x-r-y)} <= opts
                    checked += 1
        print(sorted(twin), sorted(opts), checked)


if __name__ == '__main__':
    for flag in (False, True):
        print('Allow zero:', flag)
        check(flag)
