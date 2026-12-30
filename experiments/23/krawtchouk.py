"""Exact pair inequalities for optimal signs in a weighted graph."""
from fractions import Fraction as F
from math import comb

# k, coefficients in common denominator L for 1, 1+P1 over edges, P2,
# extra coefficient on P1-Pj and j, subtracted PK.
rows = [
 (6,52,6,66,30,0,0,{1:21,3:15}),
 (7,192,21,224,126,0,0,{1:70,3:35,4:35,7:7}),
 (8,416,41,496,266,0,0,{1:154,3:91,4:35,7:27}),
 (9,176,15,216,120,0,0,{1:60,3:42,7:30,8:3}),
 (10,1664,140,1984,1305,16,10,{1:540,3:330,7:570,10:5}),
 (11,4512,352,5456,3905,0,0,{1:1232,3:660,7:2310,10:33,11:22}),
 (12,96,8,112,88,0,0,{1:36,3:55,11:5}),
 (13,5536,432,6448,5616,0,0,{1:1820,3:3003,11:1209,13:16}),
 (14,1376,112,1568,1456,0,0,{1:476,3:637,11:455}),
 (15,2160,119,2760,1785,0,0,{1:525,3:1365,15:14}),
 (16,1384,87,1652,1200,12,16,{1:440,3:840,16:7}),
 (17,5768,357,6868,4692,0,0,{1:1870,3:3060,16:119}),
 (18,752,39,936,612,0,0,{1:192,3:408,16:51}),
 (19,1232,63,1512,1197,8,19,{1:285,3:969,19:6}),
 (20,752,43,880,760,0,0,{1:230,3:570,20:3}),
]

def test(k,L,a,b,r,d,j,u):
    assert min(L,a,b,r,d,*u.values())>=0 and L>0 and r>0 and 0<=j<=k
    for t in range(k+1):
        def P(i):
            return F(sum((-1)**h*comb(t,h)*comb(k-t,i-h)
                         for h in range(i+1)),comb(k,i))
        g=a+r*P(2)-sum(w*P(i) for i,w in u.items())
        assert g>=0 and g+b*(1+P(1))+d*(P(1)-P(j))>=L,(k,t,g)
    val=F(a,L)+F(4*b,25*L)
    print(k,val,float(val))

for row in rows:test(*row)
