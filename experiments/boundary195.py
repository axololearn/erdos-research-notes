"""Thresholds for comparing two consecutive intervals in Erdős problem 195.
No external libraries. Rows are sets of vertices strictly later in the reversed right order.
"""
def forced(t,u,n,odd):
    return u>2*t and 2*u-3*t<=n and (not odd or (u-t)%2==1)

def count_leaves(n,odd):
    # Add a strict comparison, taking transitive closure. Return False on conflict.
    def add(rows,i,j):
        if i==j or (rows[j]>>i)&1:return False
        entry=rows[j]|(1<<j)
        for k in range(n):
            if k==i or (rows[k]>>i)&1:
                rows[k]|=entry
        return True

    rows=[0]*n
    for t in range(n):
        for u in range(n):
            if forced(t,u,n,odd):
                assert add(rows,t,u)
    rules=[]
    for a in range(n):
        for h in range(-n,n+1):
            if h and 0<=a+3*h<n:
                # At least one pair in the triple of comparisons is reversed.
                rules.append(tuple((a+(i+1)*h,a+i*h) for i in range(3)))
    def visit(rows):
        while True:
            weights={}
            changed=False
            for rule in rules:
                if any(rows[i]>>j&1 for i,j in rule):continue
                unknown=[(i,j) for i,j in rule if not (rows[j]>>i)&1]
                if not unknown:return 1
                if len(unknown)==1:
                    assert add(rows,*unknown[0])
                    changed=True
                else:
                    for i,j in unknown:
                        k=min(i,j),max(i,j)
                        weights[k]=weights.get(k,0)+(3 if len(unknown)==2 else 1)
            if not changed:break
        # With all clauses satisfied, a linear extension would be a counterexample.
        assert weights, 'A strict partial order satisfying all obligations was found'
        i,j=max(weights,key=weights.get)
        r1,r2=rows[:],rows[:]
        assert add(r1,i,j) and add(r2,j,i)
        return visit(r1)+visit(r2)
    return visit(rows)

def witness(v,odd):
    n=len(v)
    assert set(v)==set(range(n))
    B=v[::-1]
    for a in range(-n,n):
        for h in range(1,2*n):
            b,c,d=a+h,a+2*h,a+3*h
            if d>=n:break
            if b<0<=c and (not odd or h%2):
                assert B.index(c)>B.index(d)
            if a<0<=b:
                assert not (B.index(b)<B.index(c)<B.index(d))
            if a>=0:
                positions=[B.index(x) for x in (a,b,c,d)]
                assert positions!=sorted(positions) and positions!=sorted(positions,reverse=True)

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Assertions are required.')
    witness([0,2,1,6,3,8,7,5,4,14,15,17,16,11,18,12,10,13,9],False)
    witness([0,3,1,10,8,4,2,9,11,24,6,7,5,18,19,21,22,15,13,17,12,20,23,16,14],True)
    print('Right orders of sizes 19 and 25 verified.')
    for m,odd in ((20,False),(26,True)):
        print('Size',m,'odd steps only in 2+2:',odd,'contradiction leaves:',count_leaves(m,odd),flush=True)
