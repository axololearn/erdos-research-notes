"""Check finite windows of the recursive order in compresion.md."""
from argparse import ArgumentParser

def bits(x,m):
    return int(f'{x % m:0{m.bit_length()-1}b}'[::-1],2)

def generate(H,N):
    start=1
    while start<100*(H+1):
        start*=2
    assert N>=2*start
    def visit(q,r,labels,prior):
        if len(labels)<2: return labels
        forced=[]
        # At every level determine whether an earlier promoted label is
        # congruent to r. These labels were already removed from labels.
        extra=[]
        if not prior and q//4<=r<3*q//4:
            extra=[r-2*q,r+q]
            forced=[x for x in extra if x in labels]
            forced.sort(key=lambda x:bits(x,32*q),reverse=True)
        return forced+children(32*q,[x for x in labels if x not in forced],prior+extra)
    def children(q,labels,prior):
        groups={}
        for x in labels: groups.setdefault(x%q,[]).append(x)
        return [x for r in sorted(groups,key=lambda r:bits(r,q))
                for x in visit(q,r,groups[r],[a for a in prior if a%q==r])]
    first=sorted(range(-H,H+1),key=lambda x:bits(x,start),reverse=True)
    return first+children(start,[x for x in range(-N,N+1) if abs(x)>H],first),start

def check(H,N):
    word,q=generate(H,N)
    rank={x:i for i,x in enumerate(word)}
    assert sorted(word)==list(range(-N,N+1))
    while q*64<=N: q*=32
    count=0
    packed=0
    for step in range(1,2*N//3+1):
        for x in range(-N,N-3*step+1):
            a,b,c,d=[rank[x+i*step] for i in range(4)]
            assert not (a<b<c<d or d<c<b<a)
            if x+step<0<x+2*step and a<b and d<c:
                count+=1
                if step==q and q//4<=x+2*step<3*q//4:
                    if max(a,b,c,d)-min(a,b,c,d)<=128:
                        packed+=1
    assert packed>=q//4
    print(H,N,q,count,packed)
if __name__=='__main__':
    parser=ArgumentParser()
    parser.add_argument('H',type=int)
    parser.add_argument('N',type=int)
    args=parser.parse_args()
    check(args.H,args.N)
