"""Equal sides at a separator of four vertices, small numerical cases.

The generator lists all nonincreasing branch sizes with prescribed sum,
upper bound on each size and upper bound on the number of parts.
A capacity can be used up to the last slot if a bare path of length
at least three from the centroid is guaranteed on that side.
"""
from itertools import combinations
def parts(n,a,l):
    if n==0:
        yield ()
    elif n<=a*l:
        for i in range(min(a,n),0,-1):
            for p in parts(n-i,i,l-1): yield (i,)+p

def test(a,eps,l,r,seq):
    k=2*a+eps
    w=[(m+1)//2 for m in seq]
    p=(3*l+3)//4
    q=(r+1)//2
    u=sum(w)-l+1
    for c in range(max(1,len(seq)-p),min(q,len(seq)-1)+1):
        for I in combinations(range(len(seq)),c):
            v=sum(w[j] for j in I)
            m=sum(seq[j] for j in I)
            if not (2<=m<=k-3): continue
            spare=a-4-len(seq)
            lowL=sum(mj>=3 for j,mj in enumerate(seq) if j not in I)>spare
            lowR=sum(seq[j]>=3 for j in I)>spare
            if u-lowL<=v<=r-1+lowR: return True
    return False

if __name__ == '__main__':
    total = 0
    for a in range(6,14):
        sizes = []
        for eps in range(3):
            k = 2*a+eps
            count = 0
            for l in range(a-3+eps,a):
                for r in range(a-3+eps,a):
                    if l+r < k-4:
                        continue
                    for seq in parts(k-1,k//2,a-4):
                        if not test(a,eps,l,r,seq):
                            raise ArithmeticError((a,eps,l,r,seq))
                        count += 1
            total += count
            sizes.append(count)
        print(a, *sizes)
    print("total", total)
