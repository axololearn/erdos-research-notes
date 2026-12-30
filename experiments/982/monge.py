"""Integer products check the strict quadrilateral inequalities in the logarithmic construction."""


def data(m):
    r = (m+1)//3
    n = 2*m
    # exp(-h) with denominators cleared.
    z = [6*r-3-2*j for j in range(3*r-1)]
    while len(z)<m:
        f = (5,7)[len(z)-(3*r-1)]
        z = [u*f for u in z]+[1]
    assert len(z)==m and all(a>b for a,b in zip(z,z[1:]))
    assert all(b*b > a*c for a,b,c in zip(z,z[1:],z[2:]))
    # For an integral scaling use 3, 9, 1 for the three multipliers.
    def mat(i,j):
        q = abs(m-((j-i)%n))
        return z[q]*3**(2-i%2-j%2)
    for i in range(2):
        for j in range(i+2,i+n-1):
            assert mat(i,j)*mat(i+1,j+1)>mat(i,j+1)*mat(i+1,j)
    counts = [len({mat(i,i+j) for j in range(1,n)}) for i in range(2)]
    assert max(counts)==m-r//2
    assert sum(counts)==2*m-r
    return counts


if __name__=='__main__':
    for m in range(2,501):
        rows=data(m)
        if m<=12 or m in (20,50,500):
            print(2*m,*rows)
