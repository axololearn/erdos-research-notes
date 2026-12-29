"""Independent finite checks of substitutions in notes/195/simultaneas.md."""
from collections import Counter
from itertools import permutations

def integers(low, high, res):
    return range(low+(res-low)%4, high+1, 4)

def sites(R,b,H):
    N=R//2
    W=integers((N+3)//4,N//2,2-H)
    Z=integers((N+31)//32,N//16,-H)
    assert all((2*b+w-H)%4==0 for w in W)
    assert all((2*b+z-H)%4==2 and (3*b+2*z-H)%2==1 for z in Z)
    def test(x,z,far,m):
        y=2*x+z
        assert 64*min(x,z)>=R and 2*z+x==far<=R and y<=N
        assert (x+z)%4 and (y-H)%2==0 and (x-H)%m
        if m==4:assert (y-H)%4==0 and (x+z)%4==2
        return (x,z)
    earlier={test(w-2*z,z,w,4) for w in W for z in Z}
    assert len(earlier)==len(W)*len(Z)
    later=Counter()
    for d in integers((N+31)//32,N//24,0):
        anchors=integers((N+3)//4,3*N//8,2-H)
        assert len(anchors)>=N/32-2
        for a in anchors:
            for i in range(3):
                v=a+i*d
                w=v+d
                assert w in W and v in W and (2*b+w)<=N
                x=2*w+b-2*v
                assert w==v+(x-b)//2
                later[test(x,v,2*w+b,2)]+=1
    assert 1<=max(later.values())<=3
    return len(earlier),len(later)
def main():
    if not __debug__:
        raise RuntimeError('Run without -O or -OO to enable checks.')
    count=0
    for order in permutations(range(4)):
        if order!=(0,1,2,3):
            assert any(order[i]>order[i+1] for i in range(3))
            count+=1
    sums=[0,0]
    for N in [512,531,811,1024,1603,2048]:
        for H in range(4):
            for b in range(1,N//64+1):
                if (b-H)%2==1:
                    t=sites(2*N,b,H)
                    sums=[p+q for p,q in zip(sums,t)]
    print('permutations',count,'pairs',*sums)
if __name__=='__main__':main()
