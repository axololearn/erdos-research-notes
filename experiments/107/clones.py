"""Multiple points in the same cell, with no common tangent requirement."""
from grupos import area,polygons,patterns
from itertools import combinations, permutations
from pathlib import Path
from collections import Counter
import sys

def instances(path):
    saved={}
    for line in Path(__file__).with_name("pendientes.txt").read_text().splitlines():
        if line[0].isdigit():
            i,j,s,u,v=map(int,line.split())
            saved[name][i]=max(u,v)
        else:name=line;saved[name]={}
    for name,blocks in saved.items():
        if name.endswith("20_shrink_test"):continue
        p=[tuple(map(int,s.split())) for s in (path/(name+".txt")).read_text().splitlines()]
        t=0
        for i in range(32-sum(m-1 for m in blocks.values())):
            m=blocks.get(i,1)
            if m>1:yield name,i,m,p[:t]+p[t+m:]+[p[t]]
            t+=m
        assert t==len(p)

def endpoint(P):
    o=len(P)-1
    z={}
    for S in polygons(P):
        if S[-1]!=o:continue
        l=next(i for i in S[:-1] if all(area(P[o],P[i],P[j])>=0 for j in S[:-1]))
        r=next(i for i in S[:-1] if all(area(P[o],P[j],P[i])>=0 for j in S[:-1]))
        z[l,r]=max(z.get((l,r),0),len(S)-1)
    return z

def formula(P,m):
    n=len(P)-1
    V={}
    E=[]
    def var(*a):return V.setdefault(a,len(V)+1)
    def sig(i,j,k):
        return var(i,j,k) if i<j else -var(j,i,k)
    def inside(a,b,c):
        return (-1)**((a>b)+(a>c)+(b>c))*var('t',*sorted((a,b,c)))
    T=range(m+1)
    for i,j in combinations(T,2):
        E.append([sig(i,j,0)])
        W=[]
        for k,L,R in patterns(P,n):
            X=L if 0 in L else R
            w=var('dir',i,j,k,int(k in L))
            W.append(w)
            for a in range(n):
                E.append([-w,sig(i,j,a) if a in X else -sig(i,j,a)])
        E.append(W)
    for k in range(n):
        for i,j,l in combinations(T,3):
            Q=[sig(i,j,k),sig(j,l,k),sig(l,i,k)]
            E.extend([Q,[-x for x in Q]])
    for (l,r),size in endpoint(P).items():
        k=7-size
        if m>6 and k>=4:
            for i,j in permutations(T,2):
                use=[-sig(i,j,a) for a in sorted({l,r})]
                E.append(use+[var("end",i,j,l,r,1)])
                for a in T:
                    if a in (i,j):continue
                    for h in range(1,k-1):
                        clause=use+[-inside(a,i,j),-var("end",a,i,l,r,h)]
                        if h+1<k-1:clause.append(var("end",i,j,l,r,h+1))
                        E.append(clause)
            continue
        for F in permutations(T,k):
            if l*r==0 and tuple(sorted(F))!=F:continue
            row=[-sig(i,j,z) for i,j in zip(F,F[1:]) for z in sorted({l,r})]
            row.extend(-inside(a,b,c) for a,b,c in zip(F,F[1:],F[2:]))
            E.append(row)
    # Relation for three new points and the first ray paired with each other ray.
    if m>=5:
        for i,a,b in permutations(T,3):
            if a>b:continue
            for k in range(1,n):
                sign=1 if area(P[-1],P[0],P[k])>0 else -1
                row=[sign*inside(i,a,b),-(1 if i<a else -1)*sig(i,b,k),(1 if i<b else -1)*sig(i,a,k)]
                E.extend([row,[-z for z in row]])
    if m>6:
        for Q in combinations(T,4):
            vals=[inside(*w) for w in combinations(Q,3)]
            for x,y,z in combinations(vals,3):
                E.extend([[-x,y,-z],[x,-y,z]])
        for Q in combinations(T,7):
            for mask in range(32):
                cup=[Q[0]]+[Q[i+1] for i in range(5) if mask>>i&1]+[Q[-1]]
                cap=[Q[0]]+[Q[i+1] for i in range(5) if not mask>>i&1]+[Q[-1]]
                E.append([-inside(a,b,c) for a,b,c in zip(cup,cup[1:],cup[2:])]
                        +[inside(a,b,c) for a,b,c in zip(cap,cap[1:],cap[2:])])
    return len(V),E

if __name__=="__main__":
    assert __debug__
    root=Path(sys.argv[1])
    for name,i,m,P in instances(root):
        count,E=formula(P,m)
        label=f"{name}-{i}"
        with open(root/(label+".dim"),"w") as f:
            print("p cnf",count,len(E),file=f)
            for row in E:print(*row,0,file=f)
        print(label,m,count,len(E),flush=True)
