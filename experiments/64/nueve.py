"""Allow disjoint 5- and 9-rings. See notes/64/nueve.md."""
from fractions import Fraction as Q
from functools import cache
from bandas import admissible
from contactos import T, UNIT, allowance, ceil_root, one_length
from pentagonos import UNIT as PREC, lower


def surplus():
    bound = {}
    for d in range(17,171):
        if not admissible(d):
            continue
        cap = (2 << d.bit_length())//3 - d
        for r in (5,9):
            # Exterior walks are disjoint simple paths. Each plus the shorter
            # arc must give an earlier admissible length, as must the longer one
            # (the latter can be beyond the recursion index).
            choices = [(i-m, q-(r-2*m)) for i,q in bound.items()
                       for m in range(1,r//2+1) if admissible(i+r-2*m)]
            dp = {0:0}
            for visits in range(1,r//2+1):
                next_dp = {}
                for x,u in dp.items():
                    for e,v in choices:
                        if x+e<d:
                            next_dp[x+e] = max(next_dp.get(x+e,-10**6),u+v)
                dp = next_dp
                if visits<2: continue
                if d==42 and r==9 and visits==3: continue
                for h in range(visits,r-visits+1):
                    if d-h not in dp: continue
                    extra = (5*visits-2*h) if r==5 else (3*visits-h)
                    cap=max(cap,dp[d-h]+extra)
        bound[d]=cap
        if d<65: assert cap<=allowance(d)
        assert 20*cap<=11*d-106
    return bound


def verify_tail():
    table=surplus()
    def subtotal(d):
        cap = table[d] if d<=170 else (11*d-106)//20
        return ceil_root((one_length(d)[2]*UNIT*(1+T))**10*T**(5*(d-2)-cap),10)
    rows=[sum(subtotal(d) for d in range(b+1,4*b//3+1)) for b in (64,128,256,512,1024)]
    print('tail',rows,flush=True)
    q=Q(99,100)
    assert 2**75*T**89 < q**200
    assert sum(rows)+24*UNIT*q**2049/(1-q)<10_500_000


@cache
def contribution(value,internal,fork):
    term=lower(2*value-6) if internal else -lower(2*value-14)-1
    return 1000*term-(152*(lower(2*value)+1) if fork else 0)


def balance():
    # The omitted edge joins vertex 8 to vertex 0 and D[0]=0.
    # Previous arc state +1 points from previous to current, -1 the reverse.
    best=None
    for last in range(-12,13,2):
        states={(last,0,0):0}
        for i in range(9):
            nxt={}
            for (prev,cur,left),val in states.items():
                for right_value in ([0] if i==8 else [last] if i==7 else range(cur-12,cur+13,2)):
                    if abs(right_value-cur)>12: continue
                    if i<8 and abs(right_value-last)>12*(7-i):continue
                    for right in ([0] if i==8 else [-1,0,1]):
                        if right*(right_value-cur)!=12*abs(right):continue
                        if right==0 and cur+right_value>last:continue
                        count=(left==1)+(right==-1)
                        if count!=int(min(prev,right_value)==cur-12):continue
                        w=val+contribution(cur,count,left!=0 and right!=0)
                        if right==0 and i<8:
                            w+=1544*lower(cur+right_value-8)
                        key=cur,right_value,right
                        if key not in nxt or w<nxt[key]:nxt[key]=w
            states=nxt
        if states:
            margin=min(states.values())
            assert margin>0
            best=margin if best is None else min(best,margin)
    print('margin millionths after rotating to the omitted edge',best*10**6//(1000*PREC))


if __name__=='__main__':
    balance()
    verify_tail()
