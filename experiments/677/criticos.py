"""Arithmetic checks for notes/677/criticos.md. Coefficients run upwards."""
from itertools import product
from math import prod, isqrt
from fractions import Fraction


def trim(a):
    while len(a)>1 and not a[-1]:
        a.pop()
    return a


def plus(a,b):
    out = [0]*max(len(a),len(b))
    for v in (a,b):
        for i,x in enumerate(v):
            out[i] += x
    return trim(out)


def times(a,b):
    out = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            out[i+j] += x*y
    return trim(out)


def sub(a,b):
    return plus(a,[-x for x in b])


def power(a,r):
    out = [1]
    for _ in range(r):
        out = times(out,a)
    return out


def compose(a,b):
    out = [0]
    for x in reversed(a):
        out = plus(times(out,b),[x])
    return out


def polynomial(k):
    out=[1]
    for i in range(1,k+1):
        out=times(out,[i,1])
    return out


def derivative(a):
    return [i*a[i] for i in range(1,len(a))]


def check_div(a,b):
    rest = a.copy()
    while len(rest)>=len(b) and rest!=[0]:
        q,r = divmod(rest[-1],b[-1])
        assert not r
        rest = sub(rest,[0]*(len(rest)-len(b))+times([q],b))
    assert rest==[0]


def length_three():
    P = polynomial(3)
    dP = derivative(P)
    V = [-4,0,27]
    F = times([0,0,1],power([4,0,-27],3))
    Q = times(F,sub([1],F))
    J = [0,4,0,-175,0,2187,0,-10935,0,19683]
    check_div(compose(V,P),power(dP,2))
    assert plus(times([-352,-912,-804,-288,-36],dP),
                compose(V,times([2],P))) == [12]
    assert times(J,derivative(F)) == times([8],Q)
    check_div(power(J,16),Q)
    check_div(compose(J,P),power(dP,2))
    check_div(compose([c*(2**(9-i)) for i,c in enumerate(J)],P),power(dP,2))
    C0 = 512 * sum(map(abs,J))*3**4*12
    print("k=3 R=2 d=8 normF",sum(map(abs,F)),"normJ",sum(map(abs,J)),"C0",C0)

def rem(a,b,q):
    v=pow(b[-1],-1,q)
    a = trim([x%q for x in a])
    while len(a)>=len(b) and a!=[0]:
        w=a[-1]*v%q
        offset=len(a)-len(b)
        for j,x in enumerate(b):
            a[j+offset]=(a[j+offset]-x*w)%q
        trim(a)
    return a


def critical(k,q):
    # Trace of P^h on F_q[X] / P', computed by multiplication on 1,X,...,X^(k-2).
    P = polynomial(k)
    dP = derivative(P)
    W = [1]
    traces = [0]
    for _ in range(1,k):
        W=rem(times(W,P),dP,q)
        row = W
        t = 0
        for i in range(k-1):
            if i < len(row):
                t+=row[i]
            row = rem([0]+row,dP,q)
        traces.append(t%q)
    char = [1]
    for i in range(1,k):
        v=-sum(char[i-j]*traces[j] for j in range(1,i+1))
        char.append((v*pow(i,-1,q))%q)
    f=char[::-1]
    assert rem(compose(f,P),dP,q)==[0]
    return f


def ratios(k):
    powers=[]
    for p in range(2,k+1):
        if any(p%j==0 for j in range(2,isqrt(p)+1)):
            continue
        v=1
        while v*p<=k:
            v*=p
        while k%v:
            v//=p
        a=1
        while a*p<=k:
            a*=p
        options = [Fraction(1)]
        t=1
        while t*v<a:
            t*=p
            options.extend([Fraction(t),Fraction(1,t)])
        powers.append(options)
    for row in product(*powers):
        r=prod(row)
        if r>1:
            yield r


def bad(k,q,rs):
    assert q>k and all(q%j for j in range(2,isqrt(q)+1))
    f=critical(k,q)
    out=[]
    for r in rs:
        t=r.numerator*pow(r.denominator,-1,q)%q
        a=f
        b=[v*pow(t,i,q)%q for i,v in enumerate(f)]
        while b!=[0]:
            a,b=b,rem(a,b,q)
        if len(a)>1:
            out.append(r)
    return out


if __name__=="__main__":
    length_three()
    total=0
    for k in range(3,21):
        rs=list(ratios(k))
        assert len(set(rs))==len(rs)
        total+=len(rs)
        first=bad(k,1000003,rs)
        second=bad(k,1000033,first)
        print(k,len(rs),len(first),len(second))
        assert not second
    print("admissible pairs checked",total)
