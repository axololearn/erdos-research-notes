"""Two-copy regular template and small color-incidence checks.

Uses only the standard library. The small orders are not in the asymptotic
range for the lower bound on all nonedges.
"""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
from random import Random
from runpy import run_path

source=run_path(str(Path(__file__).with_name('check_template.py')))
local=source['local']
add=source['add']
if not __debug__:
    raise RuntimeError('Run without optimization')

def assignments(q, rng):
    # Slots in a class are labelled by (p,r). Pair p slots across copies by
    # q-regular bipartite graphs. Assign r independently at each p.
    n=q**3
    maps=[[-1]*(4*n) for _ in range(2)]
    count=0
    for parity in (0,1):
        for i,k in product((0,1),repeat=2):
            j=i^parity
            left=2*i+j
            right=2*parity+k
            length=q*q//2+(i==k)
            start_left=0 if k==0 else q*q-length
            start_right=0 if i==0 else q*q-length
            assert length>=q
            r_left=[rng.sample(range(q),q) for _ in range(length)]
            r_right=[rng.sample(range(q),q) for _ in range(length)]
            for a in range(length):
                for d in range(q):
                    b=(a+d)%length
                    index0=left*n+(a+start_left)*q+r_left[a][d]
                    index1=right*n+(b+start_right)*q+r_right[b][d]
                    assert maps[0][index0]==maps[1][index1]==-1
                    maps[0][index0]=maps[1][index1]=count
                    count+=1
    assert count==4*n and all(-1 not in a for a in maps)
    inverse=[[0]*(4*n) for _ in maps]
    for j,assign in enumerate(maps):
        for slot,z in enumerate(assign):
            inverse[j][z]=slot//q
    # Every pair of centers differs in p in a common class or differs in
    # exactly one class bit in at least one copy.
    for z,w in combinations(range(4*n),2):
        assert any(a[z]!=a[w] and (a[z]//(q*q)^a[w]//(q*q))!=3
                   for a in inverse)
    return maps

def verify(q):
    template=local(q)
    rng=Random(111600+q)
    n=q**3
    assign=assignments(q,rng)
    graph=[0]*(12*n)
    def own(first):
        second=[]
        for a in range(q):
            second+=rng.sample(first[a::q],q*q)
        return first,second
    for l in (0,1):
        start=4*n*(l+1)
        A,B,C,D=[own(list(range(start+j*n,start+(j+1)*n))) for j in range(4)]
        for i,j in product(range(2),repeat=2):
            group=2*i+j
            order=(A,B)[i][j]+(C,D)[j][i]+assign[l][group*n:(group+1)*n]
            for a,mask in enumerate(template):
                while mask:
                    bit=mask&-mask
                    b=bit.bit_length()-1
                    if a<b:add(graph,order[a],order[b])
                    mask-=bit
    assert {v.bit_count() for v in graph}=={4*q*q}
    failed=Counter()
    edges=0
    for x,y in combinations(range(12*n),2):
        count=(graph[x]&graph[y]).bit_count()
        if graph[x]&(1<<y):
            edges+=1
            assert count==1
        elif 8*count<q:
            pair_type=('centers' if y<4*n else 'center+own' if x<4*n
                      else 'same copy' if x//(4*n)==y//(4*n) else 'cross')
            failed[pair_type]+=1
    assert edges==24*q**5
    print('regular q, n, degree, edges, pairs below q/8:',
          q,12*n,4*q*q,edges,dict(failed))

if __name__=='__main__':
    for q in (3,5,7):verify(q)
