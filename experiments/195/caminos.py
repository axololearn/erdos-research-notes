"""Look for decreasing words using x↦2x−a and x↦(2x+a)/3."""
from functools import lru_cache
import sys
def test(A,J):
    @lru_cache(None)
    def wins(x,i,j):
        if 2**(i+j)<3**j:return ''
        if j==J:return None
        for a in A:
            if (x-a)%3:continue
            y=(2*x+a)//3
            z=wins(y%(3**(J-j-1)),i,j+1)
            if z is not None:return f'c{a}'+z
        if 2**(i+J+1)<3**J:
            for a in A:
                z=wins((2*x-a)%(3**(J-j)),i+1,j)
                if z is not None:return f'e{a}'+z
    bad=[];words=set()
    for x in range(3**J):
        w=wins(x,0,0)
        if w is None:bad.append(x)
        else:words.add(w)
    return bad,words
if __name__=='__main__':
    for j in range(1,int(sys.argv[1])+1):
        bad,words=test((0,1),j)
        print(j,len(bad),bad[:12],len(words),flush=True)
        if not bad:
            print(sorted(words));break
