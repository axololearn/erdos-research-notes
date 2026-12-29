"""Exact terminal scores in small degree games with deleted edges."""
from functools import lru_cache
from itertools import combinations

def values(n,missing=(),bias=None):
    E = [p for p in combinations(range(n),2) if p not in missing]
    if bias is None: bias=(0,)*n

    @lru_cache(None)
    def negamax(mask,s):
        if mask==0: return max(s)+min(s)
        play=mask
        best=-1000
        while play:
            h=play&-play
            play-=h
            i,j=E[h.bit_length()-1]
            t=[-x for x in s]
            t[i]-=1
            t[j]-=1
            v=-negamax(mask-h,tuple(t))
            if v>best: best=v
        return best

    mask=(1<<len(E))-1
    v=negamax(mask,tuple(bias))
    w=-negamax(mask,tuple(-x for x in bias))
    moves=[]
    for h,(i,j) in enumerate(E):
        t=[-x for x in bias]
        t[i]-=1
        t[j]-=1
        if -negamax(mask-(1<<h),tuple(t))==v:
            moves.append(str(i)+str(j))
    negamax.cache_clear()
    return v,w,','.join(moves)

if __name__=='__main__':
    for n in range(3,7):
        for missing,bias in [
            ((),[0]*n),
            ((),[2]+[0]*(n-1)),
            (((0,1),),[0,0]+[1]*(n-2)),
            (((0,1),(0,2)),[0]*n),
            (((0,1),(0,2),(1,2)),[2]+[0]*(n-1)),
            (((0,1),(0,2),(1,2)),[2,2]+[0]*(n-2)),
        ]:
            print(n,len(missing),bias,*values(n,missing,bias),flush=True)
        if n%2==0:
            M=tuple((i,i+1) for i in range(0,n,2))
            print('matched',n,*values(n,M,[2,2]+[0]*(n-2)),flush=True)
