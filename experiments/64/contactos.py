"""Independent implementation of the discounted contact bounds from
Á. Martínez, https://erdosproblemaday.com/submission/4hyu57 .
The C6 step is replaced by the five-contact pruning of graphs600.
Only assumes that cycle lengths are admissible and at least seventeen.
The numerical discounts for d>=65 apply to isolated pentagons.
"""
from functools import cache
from itertools import combinations, product
from fractions import Fraction as Q
from bandas import admissible, depths

UNIT = 10**9
TARGET = 141_500_000
T = Q(68,125)


def ceil_root(q, n):
    a, b = 0, 1
    while b**n < q:
        b *= 2
    while a+1 < b:
        mid = (a+b)//2
        if mid**n < q:
            a = mid
        else:
            b = mid
    return b


def allowance(d):
    if d <= 21: return 21-d
    if d <= 42: return (11,10,9,8,7,6,4,2,1,0)[d-33]
    if d <= 85: return (90 if d < 80 else 113)-d
    return (8*d-76)//15


@cache
def fee(d, count=1):
    # [n*(1+t)*t^((d-2-Q/5)/2)]^10 in units of 10^-9
    return ceil_root((count*UNIT*(1+T))**10*T**(5*(d-2)-allowance(d)), 10)


@cache
def one_length(d):
    u = [1]*(d+4)
    def pair(h):return admissible(2*(d-h))
    for h in reversed(range(2,d-1)):
        if not pair(h):
            u[h] = u[h+1]
            continue
        u[h] = 2*u[h+1]
        levels = [i for i in range(h+1,h+6) if pair(i)]
        limit = min((max(i,j) for i in levels for j in levels
                     if admissible(3*d-2*(i+j-h))), default=h+6)
        thin = u[limit] if limit <= d-9 else 0
        u[h] = min(u[h],max(2*u[h+2],u[h+2]+3*thin))
        k = d-h
        if k == 42 and 65 <= d <= 85:
            # Path of five contacts. Four internal overlaps in [5,j).
            j = (d+5)//8
            assert j > 5 and 512 < 3*(d+4*k-8*(j-1)) and d+4*k-40 < 256
            u[h] = min(u[h],64*(2*u[h+10]+u[h+j]))
    return u


def check_tail():
    q = Q(989,1000)
    assert 2**225*T**268 < q**600
    sub = [sum(fee(d,one_length(d)[2]) for d in range(b+1,4*b//3+1))
           for b in (64,128,256,512,1024)]
    print('tail',sub,flush=True)
    assert sum(sub) + 24*UNIT*q**2049/(1-q) < 9_500_000


def shape(p,m,i,j):
    return min(p,m),max(p,m),min(i,j),max(i,j)


def triple_key(p,a,b):
    def flip(x):return x[0],x[2],x[1]
    return (p,*min(sorted([a,b]),sorted([flip(a),flip(b)])))


class Group:
    def __init__(self,start):
        self.short = start == 17
        self.values = tuple(range(start,start+5))
        self.pairs = {shape(p,m,i,j) for p,m in product(self.values,repeat=2)
                      for i in range(1,min(p,m)) for j in range(1,min(p,m)-i)
                      if admissible(p+m-2*(i+j))}
        self.omit = set()

    @cache
    def link(self,p,first,second):
        m,i,j = first
        n,u,v = second
        if triple_key(p,first,second) in self.omit:
            return False
        cap = min(m,n)-1
        for l in depths(i,u,cap):
            for r in depths(j,v,cap):
                if shape(m,n,l,r) not in self.pairs:
                    continue
                if (self.omit and (triple_key(m,(p,i,j),(n,l,r)) in self.omit or
                                   triple_key(n,(p,u,v),(m,l,r)) in self.omit)):
                    continue
                if (i,j) == (u,v) or (i-u)*(j-v)>0:
                    return True
                if admissible(p+m+n-2*(max(i,u,l)+max(j,v,r))):
                    return True
        return False

    def val(self,l,r,S):
        if self.short:
            return self._val(min(l,r),max(l,r),tuple(sorted(S)))
        return self._val(1,l+r-1,tuple(sorted(S)))

    @cache
    def _val(self,l,r,S):
        if not S:return 0
        p=S[0]
        if l+r>=p:
            return max(fee(p),self.val(l,r,S[1:]))
        if len(S)==1:
            cap=fee(p)*one_length(p)[l+r]
            if cap<=2*fee(p):return cap
            return self.cliques(l,r,S,p,fee(p),cap)
        rest=[self.val(l,r,S[:i]+S[i+1:]) for i in range(len(S))]
        low=max(rest)
        cap=min(x+self.val(l,r,[d]) for x,d in zip(rest,S))
        assert low<=cap
        for d in S:
            if cap==low:break
            cap=min(cap,self.cliques(l,r,S,d,low,cap))
        return cap

    def cliques(self,l,r,S,p,base,cap,*,propagate=False):
        sig = []
        for m in S:
            for i in range(l,min(m,p)):
                for j in range(r,min(m,p)-i):
                    if p in S:
                        valid = shape(p,m,i,j) in self.pairs
                    else:
                        valid = admissible(p+m-2*(i+j))
                    if valid:
                        sig.append((m,i,j))
        def weight(z):
            m,i,j = z
            return self.val(i+1,j+1,[m])
        sig.sort(key=weight,reverse=True)
        weights=list(map(weight,sig))
        adj=[0]*len(sig)
        for a,b in combinations(range(len(sig)),2):
            if self.link(p,sig[a],sig[b]):
                adj[a] |= 1<<b
                adj[b] |= 1<<a
        alltypes=(1<<len(sig))-1
        seen=0
        together=[0]*len(sig)
        chosen={}
        best=base
        steps=0

        def search(value,available,removed,selected):
            nonlocal seen,best,steps
            if propagate and value>=TARGET:
                mask = selected|available
                seen |= mask
                for a in bits(mask):
                    together[a] |= mask
                return
            if value>best:
                best=value
            if not available or best>=cap:
                return
            steps += 1
            if not self.short and steps>90000:
                best=cap
                return
            # Weighted greedy colouring gives an upper bound for an extension.
            used=0
            upper=value
            while upper<=best:
                cls=available^used
                if not cls:return
                upper+=weights[(cls & -cls).bit_length()-1]
                while cls:
                    x=cls & -cls
                    used |= x
                    cls ^= x
                    cls &= ~adj[x.bit_length()-1]
            # Only maximal cliques need to be visited.
            pivot=removed or available
            pivot=(pivot & -pivot).bit_length()-1
            for a in bits(available & ~adj[pivot]):
                m,i,j=sig[a]
                old=chosen.get((i,j),())
                new=chosen[i,j]=old+(m,)
                inc=self.val(i+1,j+1,new)-self.val(i+1,j+1,old)
                assert 0<=inc<=weights[a]
                search(value+inc,available & adj[a],removed & adj[a],selected | 1<<a)
                chosen[i,j]=old
                if best>=cap:return
                removed |= 1<<a
                available ^= 1<<a

        search(fee(p) if p in S else 0,alltypes,0,0)
        if propagate:
            for a in bits(alltypes ^ seen):
                self.lost.add(shape(p,*sig[a]))
            for a in range(len(sig)):
                for b in bits(adj[a] & ~together[a]):
                    self.block.add(triple_key(p,sig[a],sig[b]))
        return min(cap,best)

    def refine(self):
        for step in range(40):
            self.lost,self.block=set(),set()
            self._val.cache_clear()
            self.link.cache_clear()
            for pivot in self.values:
                self.cliques(1,1,self.values,pivot,TARGET-1,TARGET,propagate=True)
            self.pairs.difference_update(self.lost)
            self.omit.update(self.block)
            print('pairs',len(self.pairs),'blocked',len(self.omit),flush=True)
            if not self.pairs:
                assert max(fee(p) for p in self.values) < TARGET
                return
        raise AssertionError('Inconclusive')


def bits(a):
    while a:
        x=a & -a
        yield x.bit_length()-1
        a ^= x


def main():
    check_tail()
    small=Group(17)
    adj=[small.cliques(1,1,small.values,p,0,UNIT) for p in range(33,43)]
    print('exterior pivot',adj,flush=True)
    small.refine()
    rows=[]
    for lower in (33,38):
        group=Group(lower)
        row=[group.val(1,1,group.values[:i]) for i in range(6)]
        rows.append(row)
        print('lengths starting at',lower,row,flush=True)
    for i,item in enumerate(adj):
        assert item+rows[0][min(i+1,5)]+rows[1][max(i-4,0)]<=TARGET
    print('ok')


if __name__=='__main__':
    main()
