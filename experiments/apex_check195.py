"""Independent of z3. Branch on node preferences, then on other variables.
A finite binary tree is a proof if both signs lead to a contradiction at
each internal node. A contradiction is certified by Boolean unit propagation.
"""
from apex_cnf195 import Window
from collections import Counter
def solve(m,span=20,limit=10000):
    w=Window(m,5*m,span,full=(m==8))
    clauses=w.clauses
    names=list(w.names)
    total=0
    def prove(rows):
        nonlocal total
        total+=1
        if total>limit:raise TimeoutError
        while True:
            N=[]
            u=set()
            for c in rows:
                if len(c)==1:u.add(c[0])
                if not c:return 1
            if any(-i in u for i in u):return 1
            if not u:break
            for c in rows:
                if any(i in u for i in c):continue
                d=tuple(i for i in c if -i not in u)
                if not d:return 1
                N.append(d)
            rows=N
        if not rows:raise ValueError('Satisfiable')
        count=Counter(abs(x) for c in rows for x in c)
        def key(i):
            name=names[i-1]
            return ((3 if name[0]=='t' and name[1]<=8 else 2 if name[0]=='e' else 1),count[i],-i)
        q=max(count,key=key)
        return sum(prove(rows+[(v,)]) for v in (-q,q))
    return prove(clauses),total

if __name__=='__main__':
    for m in [*range(9,15),8]:
        leaves,nodes=solve(m)
        print('m',m,'full' if m==8 else 'maximum','leaves',leaves,'nodes',nodes)
