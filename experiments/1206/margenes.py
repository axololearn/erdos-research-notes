"""Check strict exponent margins in corto.md and aplicacion.md with rational arithmetic."""
from fractions import Fraction as F
from itertools import product

def check(name, gap):
    if gap <= 0:
        raise ArithmeticError((name, gap))
    print(name, gap)

# lambda=X^(-d), U=X^(-a), affine margins on a rectangle.
for d, a in product((F(0), F(3, 100)), (F(0), F(6, 100))):
    v1 = F(2, 3) + (d-a)/3
    v2 = F(2, 3) + (a-d)/6
    if v1+2*v2 != 2 or 2*v1-2*d != 2*v2-d-a:
        raise ArithmeticError('slope budgets')
    sides = (v1, v1-2*d, v2, v2-d-a)
    check('min side vs 1/9', min(sides)-F(1, 9))
    check('max side vs 7/9', F(7, 9)-max(sides))
    check('area vs secondary', 2*v1-2*d - (1+max(v1, v2)/3))
check('large gcd', F(1, 18) - F(2, 3)*F(5, 100))

w = F(1, 9)-F(1, 10000)
a = F(989, 1000)
b = F(99, 100)
degree = F(36, 100)
check('initial deletion', 1+degree-F(4, 3)/a)
check('cycle scales', a**4-F(95, 100))
for r, v in ((2, 5), (3, 9), (4, 12)):
    loss = 1+degree*(r-1)-F(95, 100)*w*v
    check('cycle '+str(r), F(86, 100)-loss)
check('first far case', F(88, 100)-(F(6, 5)-F(16, 5)*w))
check('second far case', F(88, 100)-(F(132, 100)-F(397995, 100000)*w))
check('sampling vs far', 1-w-F(88, 100))
check('lower bound for V', b*(F(4, 3)-2*w)-2*w-F(87, 100))
check('geometric decay', F(1, 9)-F(1, 10)*F(1, 2)-F(1, 100)-F(1, 20))
check('envelope', 4-F(1, 10)-(1+F(1, 10))/a)
