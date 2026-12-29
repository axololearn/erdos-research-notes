"""Root (odd-step) order tests. The auxiliary order is not an N-enumeration."""
from itertools import permutations, combinations, product
from collections import deque
from order195 import constraints,obstruction


def partition(word, outer=0):
    """Return the smallest late part V, or None if U,Y,V cannot be used."""
    bad, edges = constraints(word)
    if any((b-a)%2 for a,b,c,d in bad): return None
    U,V=set(),set()
    for d,c in edges:
        if (d-c)%2:
            if d%2==outer: U.add(d)
            else: V.add(c)
    old=set(word)
    mid=[a for a in word if a%2!=outer]
    queue=deque(sorted(V))
    while queue:
        d=queue.popleft()
        if d in U: return None
        for a in mid:
            if (d+2*a)%3:continue
            b=(d+2*a)//3
            c=2*b-a
            if b not in old and c not in old and b not in V:
                V.add(b)
                queue.append(b)
    return V


def check(word,late,outer,limit):
    """Literal finite comparison check for all odd-step progressions."""
    past=set(word)
    rest=[x for x in range(-limit,limit+1) if x not in past]
    order=list(word)+sorted(rest,key=lambda x:2 if x in late else int(x%2!=outer))
    t={x:i for i,x in enumerate(order)}
    for a,b in combinations(order,2):
        if (b-a)%2==0: continue
        c,d=2*b-a,3*b-2*a
        if t[b]<t.get(c,-1)<t.get(d,-1):
            return False
    return True


def finite_possible(word,outer,limit):
    """Enumerate all choices of U,V on a small window, including both empty cases."""
    free=[x for x in range(-limit,limit+1) if x%2==outer and x not in word]
    for bits in product([0,1],repeat=len(free)):
        late={x for x,bit in zip(free,bits) if bit}
        if check(word,late,outer,limit): return True
    return False


def witness():
    for length in range(3,8):
        for w in permutations(range(8),length):
            if min(w)>0 or obstruction(w):continue
            _,edges=constraints(w)
            for side in (0,1):
                v=partition(w,side)
                if v is None:continue
                early={d for d,c in edges if d%2==side and c%2!=side}
                late={c for d,c in edges if c%2==side and d%2!=side}
                if not late or not early:continue
                if min(early)<max(late) and min(late)<max(early) and len(v)>len(late):
                    return w,side,sorted(early),sorted(late),sorted(v)


if __name__=='__main__':
    count=0
    for length in range(1,4):
        for w in permutations(range(-2,3),length):
            for k in (0,1):
                v=partition(w,k)
                lim=max(1, max(w)*3-2*min(w),2*max(w)-3*min(w))
                assert finite_possible(w,k,lim)==(v is not None)
                if v is not None:assert check(w,v,k,lim+7)
                count+=1
    print('brute force cases',count)
    print('interlaced requirements',witness())
