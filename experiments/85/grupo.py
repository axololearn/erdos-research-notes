"""Direct check of the group and generating set of Niedbala Giraudin §6."""
from itertools import product
G = set(product(range(8),range(2),range(3)))
S = {(0,1,0),(1,0,0),(7,0,0),(1,1,1),(5,1,2),(6,1,1),(6,1,2)}
one = (0,0,0)
def mul(s,t):
    a,b,c = s
    d,e,f = t
    return ((a+3**b*d)%8,b^e,(c+f)%3)
if not all(any(mul(s,t)==one for t in S) for s in S): raise ValueError
D = {mul(s,t) for s in S for t in S}-{one}
if len(D)!=42: raise ValueError
B=G-D-{one}
print('uncovered',sorted(B))
K={one}
while (M:=K|{mul(s,t) for s in K for t in B})!=K:
    K=M
print('component',len(K))
