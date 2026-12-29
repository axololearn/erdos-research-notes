"""Exact checks of local orientation and single exchange identities on two designs."""
from itertools import combinations, permutations
from math import comb
from random import Random
from collections import Counter


def systems(k):
    # Enumerate designs with a cyclic automorphism on 2k-1 points fixing
    # the last point. Generate one witness by an exact cover of deletions.
    n = 2*k
    mask = (1<<n)-1
    def orbit(B):
        return {sum(1 << ((x+i)%(n-1)) for x in B)+(1 << (n-1)) for i in range(n-1)}
    choices = {}
    for B in combinations(range(n-1),k-1):
        S = orbit(B)
        key = min(S)
        if key in choices:
            continue
        S |= {mask^X for X in S}
        rows = {X^(1<<j) for X in S for j in range(n) if X>>j&1}
        if len(rows)==k*len(S):
            choices[key] = (S,rows)
    remaining = {sum(1<<x for x in B) for B in combinations(range(n),k-1)}
    def cover(left):
        if not left:
            return set()
        r = min(left)
        for S,rows in choices.values():
            if r in rows and rows <= left:
                tail = cover(left-rows)
                if tail is not None:
                    return tail|S
        return None
    A = cover(remaining)
    support = Counter(X^(1<<j) for X in A for j in range(n) if X>>j&1)
    assert set(support)==remaining and set(support.values())=={1}
    return A


def relabel(D,p):
    return frozenset(sum(1<<p[i] for i in range(len(p)) if X>>i&1) for X in D)


def transition(A,D,i,j,z):
    x,y,w = 1<<i,1<<j,1<<z
    return sum(X&(x|y|w)==x and X^x^y in D for X in A)


def test(k):
    A = systems(k)
    n = 2*k
    if k==4:
        labels = {relabel(A,p) for p in permutations(range(n))}
        assert len(labels)==30
    else:
        r = Random(835)
        labels = {relabel(A,r.sample(range(n),n)) for _ in range(512)}|{frozenset(A)}
    B = len(A)
    K = B//(2*(n-1))
    assert 2*K*(n-1)==B==comb(n,k)//(k+1)
    trials = counts = 0
    values = Counter()
    for D in labels:
        H = A&D
        L = len(H)//2
        assert len(H)==2*L
        for i,j in combinations(range(n),2):
            p = list(range(n))
            p[i],p[j] = j,i
            J = len(A&relabel(D,p))
            inside = sum(X>>i&1 and X>>j&1 for X in H)
            assert J+2*L==2*K+6*inside
            assert (J==0)==(L==K and inside==0)
            counts+=1
        for i,j,z in combinations(range(n),3):
            p = list(range(n))
            p[i],p[j],p[z] = z,i,j
            c = transition(A,D,i,j,z)-transition(A,D,j,i,z)
            assert c==transition(A,D,j,z,i)-transition(A,D,z,j,i)
            assert c==transition(A,D,z,i,j)-transition(A,D,i,z,j)
            assert (c-K+L)%2==0
            # Compute the intersection with each orientation directly.
            def move(Y,i,j,z):
                return ((Y&~(1<<i|1<<j|1<<z)) | ((Y>>i&1)<<z)
                        | ((Y>>j&1)<<i) | ((Y>>z&1)<<j))
            J = sum(move(Y,i,j,z) in A for Y in D)
            Q = sum(move(Y,j,i,z) in A for Y in D)
            assert J-Q==6*c
            values[c]+=1
            trials+=1
    print(k,len(labels),counts,trials,min(values),max(values),flush=True)


if __name__=='__main__':
    assert __debug__
    test(4)
    test(6)
