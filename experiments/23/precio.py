"""Cubicas por interpolacion en Bernstein, solo aritmetica racional."""
from fractions import Fraction as Q


def mincoeff(f, a, b):
    v = [f((a*(3-i)+b*i)/3) for i in range(4)]
    r = 27*v[1] - 8*v[0] - v[3]
    s = 27*v[2] - v[0] - 8*v[3]
    return min(v[0], (2*r-s)/18, (2*s-r)/18, v[3])


def check(b, K, w, slope=Q()):
    L = lambda m: w + slope*(Q(1, 2)-m)
    def test(m):
        c = 1-m
        return 4*L(m)-m*c
    def first(m):
        c = 1-m
        return (8*L(m)-m*c)*(m-2*b*c)-2*b*c*c*m
    def second(m):
        c = 1-m
        u = 16*b*c*(K-1)
        return 4*L(m)*(K*m+u)-m*c*(m+u)
    split = {Q(1,18): Q(9,50), Q(7,125): Q(23,125)}.get(b,Q(3,20))
    assert split > 2*b*(1-split)
    assert mincoeff(test, Q(), split) > 0
    for f in [first, second]:
        for k in range(15):
            n = 2**k
            step = (1-split)/n
            low = min(mincoeff(f, split+i*step, split+(i+1)*step) for i in range(n))
            if low > 0:
                print(b, K, w, slope, f.__name__, n, low)
                break
        else:
            raise ArithmeticError(f.__name__)

if __name__ == '__main__':
    check(Q(20,593), Q(4), Q(20,593))
    check(Q(1,18), Q(4), Q(379,10000))
    check(Q(2,47), Q(3), Q(3433,100000), Q(21,1000))
    check(Q(7,125), Q(9,2), Q(47,1250))
    p = Q(2486,10000)
    print((Q(1,25)-Q(3433,100000)-Q(21,1000)*(Q(1,2)-2*p))*p*p/15)
