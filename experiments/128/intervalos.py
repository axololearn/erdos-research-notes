"""Rational margins of estabilidad.md. Not the Bernstein part of the proof."""
from fractions import Fraction as F

# Keep denominators explicit for decimals with leading zeros.
k=F('23.315')
p0,p1=F('.291'),F('.295')
q0,q1=1-p1,1-p0
f=lambda p: 4*(1-p)-k*p*(1-2*p)
assert p0<(k+4)/(4*k)<p1
assert min(f(p0),f(p1))>0
t=F('.000162')
assert (k-12-8*t)**2<128
d0,d1=F('.694'),F('.721')
assert q0>d0 and (q0-d0)**2>t*d0
assert q1+t/2<d1 and (d1-q1)**2>t*d1
a0,a1=F('.403'),F('.426')
assert a0<2*p0*d0 and 2*p1*d1<a1
eps=F('.000006')
assert t*d1/k<eps
assert a1*p1/q0<F('.18')<4*F('.42')*(a0-p1)
var=F('.000036')
assert eps*(a1/p0+1/q0**2)/F('.58')<var
slope=2*(q0+d0)/k
assert slope>F('.12') and 2*(q1+d1)/k-p0<F('-.16')
delta=F('.000022')
assert eps*(1+p1/slope)<delta
assert delta*a1/p0+eps/q0**2<F('.000045')
mass=F('.013')
assert var/(a0-F('.35'))**2<mass
assert F('.35')-mass>F(1,3)
assert (1-mass-(F('.006')+mass*F('.35'))/a0)/2>F('.480')
assert F('.000045')/(F('.337')*F('.01'))<F('.014')
assert var/(F('.442')-a1)**2<F('.141')
assert F('.229')*F('.722')/2<(q0+F('.693'))**2/k
print('All rational margins verified.')
