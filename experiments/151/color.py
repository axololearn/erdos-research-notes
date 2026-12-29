from surplus import *
def pot(a):
    n=len(a)
    colorings=lambda i: [v for v in range(n) if i>>v&1]
    edges=[(i,j) for j,b in enumerate(a) for i in range(j) if b>>i&1]
    e=len(edges)
    tot=(1<<(1<<e))-1
    yes=[]
    for r in range(e):
        step=1<<r
        yes.append(tot//((1<<step)+1))
    for c in range(1<<n):
        if not tot: break
        mask=tot
        for r,(i,j) in enumerate(edges):
            x=c>>i&1
            if x==(c>>j&1):
                mask&=yes[r] if x else ~yes[r]
        tot^=mask
    return tot.bit_count()
if __name__=='__main__':
    for n in range(8,12):
        B=Counter()
        for line,a in graphs(n):
            d=[b.bit_count() for b in a]
            if star(a)>7: continue
            delta=sum(d)-3*n
            p=pot(a)
            if not p: continue
            if delta>=0:
                print(n,delta,p,line,''.join(map(str,sorted(d))),out(a))
            B[delta]+=1
        print(n,B)
