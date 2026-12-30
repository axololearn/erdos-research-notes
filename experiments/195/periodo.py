"""Exhaust the cyclic carries and check the matching order at small radii."""
def rank_bits(x,mod):
    return int(f'{x%mod:0{mod.bit_length()-1}b}'[::-1],2)

def run(D):
    q=D & -D
    for u in range(1,D):
        for v in range(1,D):
            w=(2*v-u)%D
            if w==0 or len({u,v,w})!=3:
                continue
            h=(u+w-2*v)//D
            i,j,k={0:(1,0,-1),1:(0,0,-1),-1:(-1,-1,0)}[h]
            a,b,c=u+D*i,v+D*j,w+D*k
            assert a+c==2*b and a*b>0 and b*c<0
            assert abs(2*c-b)<=3*D
    P={x+y for x in range(1,D) for y in [D,-2*D]}
    def key(x):
        return (rank_bits(x,q),x not in P,(-1 if x in P else 1)*rank_bits(x,1<<(8*D).bit_length()))
    r={x:i for i,x in enumerate(sorted(range(-4*D,4*D+1),key=key))}
    total=0
    for h in range(1,8*D//3+1):
        for a in range(-4*D,4*D-3*h+1):
            b,c,d=a+h,a+2*h,a+3*h
            assert not (r[a]<r[b]<r[c]<r[d] or r[d]<r[c]<r[b]<r[a])
            if b<0<c and r[a]<r[b] and r[d]<r[c]:
                assert h%q==0
                total+=1
    assert all(r[x+D]<r[x] and r[x-2*D]<r[x-D] for x in range(1,D))
    return total

if __name__=="__main__":
    print([run(D) for D in range(2,65)])
