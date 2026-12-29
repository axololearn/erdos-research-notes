"""Integers implied by the reciprocal and switching criteria, not lower bounds."""
from fractions import Fraction as F
def budget(d):
    B=2*d*(d-1)
    C=F(5*d*d,2)
    for k in range(2,B+2):
        q,a=divmod(k,2)
        if 6*q+2*a>=C+B-F(1,3)-a*(C-1-B)/(B+1):
            return k
    return B+1
if __name__=='__main__':
    for d in range(6,41):
        print(d,5*d*d//4,budget(d))
