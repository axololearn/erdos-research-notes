"""Independent cardinality and residue DP, without searching for paths."""
for p in (59,67):
    Q=(p-1)//2
    for fam in (0,1):
        labels=[i for i in range(1,p) if i==1 or pow(i,Q,p)==(1,p-1)[fam]]
        rows=[[int(j==0 and k==0) for j in range(p)] for k in range(Q)]
        for a in labels:
            for k in range(Q-1,0,-1):
                rows[k]=[x+rows[k-1][(j-a)%p] for j,x in enumerate(rows[k])]
        sums=[row[1] for row in rows]
        print(p,fam,sum(sums),sums)
    w=64 if p<64 else 128
    for goal in range(p):
        for u in range(1,p):
            bits=(((1<<u)<<goal)&((1<<w)-1))|((1<<u)>>(p-goal))
            assert [i for i in range(p) if bits & (1<<i)]==[(u+goal)%p]
