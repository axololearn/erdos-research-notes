"""Decision procedure for a prefix, a binary middle and its reversed suffix.
This only concerns the auxiliary order in notes/195/cola-finita.md.
"""
from collections import deque
from functools import cmp_to_key
from itertools import permutations, product
from order195 import constraints, brute


def preference(x,y,choices):
    """A node is (modulus, residue); missing choices prefer a zero bit."""
    assert x!=y
    power = (x-y)&(y-x)
    node = power,x%power
    return (x//power)%2 == choices.get(node,0)


def decide(prefix,choices):
    banned=set()
    late=set()
    failures,edges = constraints(prefix)
    if failures:
        return None
    for d,c in edges:
        if preference(d,c,choices):
            banned.add(d)
        else:
            late.add(c)
    todo=deque(sorted(late))
    old=set(prefix)
    while todo:
        d=todo.popleft()
        if d in banned:
            return None
        for a in prefix:
            if (d+2*a)%3:continue
            b=(d+2*a)//3
            c=2*b-a
            if b in old or c in old or b in late: continue
            if preference(b,c,choices):
                late.add(b)
                todo.append(b)
    return late


def restriction(prefix,choices,late,limit):
    key=cmp_to_key(lambda x,y: 0 if x==y else (-1 if preference(x,y,choices) else 1))
    res=sorted(set(range(-limit,limit+1))-set(prefix),key=key)
    return list(prefix)+[x for x in res if x not in late]+[x for x in reversed(res) if x in late]


def direct_test():
    checks=masks=0
    # In [-5,5] all seed pairs for a prefix in [-1,1] are represented.
    for size in range(1,4):
        for p in permutations([-1,0,1],size):
            for bits in product((0,1),repeat=3):
                choice=dict(zip(((1,0),(2,0),(2,1)),bits))
                minimum=decide(p,choice)
                free=sorted(set(range(-5,6))-set(p))
                found=False
                for mask in product((0,1),repeat=len(free)):
                    late={x for x,t in zip(free,mask) if t}
                    masks+=1
                    if not any(brute(restriction(p,choice,late,5))):
                        found=True
                        assert minimum is not None and minimum<=late
                assert found==(minimum is not None)
                if found: assert not any(brute(restriction(p,choice,minimum,6)))
                checks+=1
    print('instances',checks,'direct masks',masks)
    example=[0,1,5,6]
    choice={(1,0):0,(2,0):1,(4,1):1}
    minimum=decide(example,choice)
    assert minimum=={2,4,10}
    print(example,sorted(minimum))
    from order195 import internal
    assert not any(internal(restriction(example,choice,minimum,400)))
    print('Checked example on [-400,400]')


if __name__=='__main__':direct_test()
