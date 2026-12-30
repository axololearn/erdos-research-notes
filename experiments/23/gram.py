"""Exact tests for the Clebsch orbit, moments and spectral threshold."""
from fractions import Fraction as F
from itertools import product, combinations

V=[x for x in product((-1,1),repeat=5) if x.count(-1)%2==0]
n=len(V)
assert n==16

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def gram(x,y):
    return F(dot(x,y),5)

def edge(x,y):
    return int(dot(x,y)==-3)

edges=[(x,y) for x,y in combinations(V,2) if edge(x,y)]
assert len(edges)==40
p=F(2*len(edges),n*n)
h=F(sum(gram(x,y)**2 for x,y in product(V,repeat=2)),n*n)
b=F(sum(edge(x,y)*gram(x,y) for x,y in product(V,repeat=2)),n*n)
assert p==F(5,16) and h==F(1,5) and b==F(-3,16)
for i in range(5):
    assert sum(x[i] for x in V)==0
    for j in range(5):
        assert sum(x[i]*x[j] for x in V)==n*(i==j)
        for k in range(5):
            assert sum(x[i]*x[j]*x[k] for x in V)==0
for i,j in edges:
    def side(x):
        return dot(x,i)+dot(x,j)
    assert {abs(side(x)) for x in V}=={2}
    uncut=sum(side(x)*side(y)>0 for x,y in edges)
    assert F(uncut,n*n)==F(1,32)
for i,j in product(V,repeat=2):
    assert sum(edge(i,x)*edge(x,j) for x in V)==3*(i==j)-2*edge(i,j)+2

# Spectral computation for H^2=3I-2H+2J and degree five.
eig=[F(5,16)]+[F(1,16)]*10+[F(-3,16)]*5
assert sum(eig)==0 and sum(x*x for x in eig)==p
t=F(1,80)
r=[max(0,-x-t) for x in eig]
assert sum(r)==F(7,8)
psi=t+F(4,7)*sum(x*x for x in r)
assert psi==-b-F(7,16)*h==F(1,80)+F(7,25)*p
print("p",p,"Gram square",h,"edge product",b,"Psi",psi,"uncut",F(uncut,n*n))

# Gram section 4.
d=F(1,200000)
assert F('1.3')**2*d < (F('.768')*F('.004')-3*d)**2
assert F('206.25')*d < F('.3085')*F('.058')**2
assert 25*d/F('.44')<(F('.075')-F('.058'))**2
assert 25*d<(F('.070')-F('.058'))**2
assert F('.625')*d<F('.004')**2*F('.3085')
bound=(F('.3165')+F('.0026')+F(25,32)*(F('.070')**2+F('.2')*F('.075')**2)
       -F(15,16)*F('.08')*F('.942')**2/F('.404'))
assert bound<F('.16')
print('four times beta, upper bound',bound)
