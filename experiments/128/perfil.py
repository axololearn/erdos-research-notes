"""Exact check for the maximum cut criterion in notes/128/perfil.md."""
from fractions import Fraction as F

rows = [(978,6164),(1000,6144),(1050,6100),(1100,6077),(1200,6010),
        (1300,5930),(1400,5883),(1500,5820),(1600,5747),(1700,5709),
        (1800,5660),(1900,5602)]

for d,k in rows:
    E=F(d,10000)
    K=F(k,1000)
    for j in range(4):
        a=F(1,2)*F(25,21)**j
        b=min(a*F(25,21),F(1))
        U=2*E-F(1,25)
        V=F(441,425)**j*a*a/25
        W=K*E*E-2*a*U-4*V
        # U x^2 + W x + V(8a-1) at the constrained minimizer
        x=min(a,max(2*a-b,-W/(2*U)))
        assert U*x*x+W*x+V*(8*a-1)>=0
    print(d,k)
