"""Limits of arbitrary extension vs. allowing the colour of L to change."""
from collections import Counter
from itertools import combinations
from review_extension import partitions, fixed, extend


def solve_free(lines,k,m):
    """Allow the fresh colour of L or a swap with any non-anchored colour."""
    def swap(a,c):
        return 0 if a==c else c if a==0 else a
    anchored={c for _,i,c in lines if i}
    return any(extend([(p,i,swap(a,c)) for p,i,a in lines],k,m)
               for c in set(range(k+m))-anchored)


def test(m,k):
    c=Counter()
    for cliques in partitions(set(combinations(range(m),2))):
        for lines in fixed(cliques,k,m):
            if any(a==0 for _,_,a in lines):continue
            w=len({a for _,_,a in lines})
            c['total']+=1
            ok=extend(lines,k,m)
            if not ok:
                c['no_extension']+=1
                if any(i for _,i,_ in lines):
                    c['no_extension_anchored']+=1
            if m+1<=w<=k+1:
                c['preserve']+=1
                assert ok
            if w<=m:
                c['small']+=1
                if not ok and not solve_free(lines,k,m):
                    c['needs_more']+=1
            if not ok and not any(i for _,i,_ in lines) and w<=m:
                c['pure_obstruction']+=1
    print('m',m,'k',k,sorted(c.items()))

if __name__=='__main__':
    for m,k in [(3,2),(3,3),(4,3),(4,4),(4,5)]:
        test(m,k)
