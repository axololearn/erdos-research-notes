"""Explicit rational step partition. No files or packages are required."""
D=10**16
cd=[(-6,0),(4,2),(36,10),(41,12),(83,33),(88,36),(120,60),(130,68)]
def ab(k):
    assert k>=4
    return {4:(47,104),5:(51,124),6:(63,196)}.get(k,(10*k+5,5*k*(k+1)))
def partition(beta=579,stride=80,cap=1000000):
    # In the first few cells the empirical correlation is close to beta/1000 * sqrt(s).
    # This suggests a useful step mesh. Proof only uses its explicit endpoints.
    sm=[4382,3225,2422,1864,1477,1197]
    radii=[8803,8136,5618,3959,2480,940,600]
    radii=[D*r//10000 for r in radii]
    steps_index=list(range(4,11))
    while steps_index[-1]<cap:
        v=steps_index[-1]
        steps_index.append(v+max(1,v//stride))
    breaks=[D*r//10000 for r in sm]
    for i,j in zip(steps_index[6:],steps_index[7:]):
        breaks.append(D*4000**2//(beta*(i+j+1))**2)
    return radii,list(reversed(list(zip([D]+breaks,steps_index))))
def data(*pars):
    radii,rows=partition(*pars)
    assert radii[0]<D and radii[-1]>0 and all(x>y for x,y in zip(radii,radii[1:]))
    assert rows[-1]==(D,4)
    jump=[]
    mass=0
    l=0
    old=None
    for r,k in rows:
        assert l<r<=D
        a,b=ab(k)
        mass+=8*a*(r-l)
        if old is not None:jump.append((l,2*(old-b)))
        l=r
        old=b
    l=0
    for (c,d),r in zip(cd[::-1],radii[::-1]+[D]):
        mass-=2*d*(r-l)
        l=r
    for i,r in enumerate(radii):
        jump.append((D-r,cd[i+1][0]-cd[i][0]))
    assert all(r>0 and w>0 for r,w in jump)
    return mass,sorted(jump)

if __name__=='__main__':
    import sys
    mass,jumps=data(*map(int,sys.argv[1:]))
    print(D,mass,len(jumps))
    for a,b in jumps:print(a,b)
