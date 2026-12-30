"""Test the common period obstruction on small binary order comparators.

A table row gives the target states on bit pairs 00,01,10,11 respectively.
For custom tables use python3 fases.py <table.json>. Does not certify that
the comparator defines an omega-order or check progression avoidance.
"""
import json
from itertools import product
from math import gcd,lcm
import sys

def exponent(f):
    # Eventual period of powers of f as a transformation.
    n=1
    for a in range(len(f)):
        seen={}
        while a not in seen:
            seen[a]=len(seen)
            a=f[a]
        n=lcm(n,len(seen)-seen[a])
    return n

def check(T,maxdepth=6):
    assert T and all(len(row)==4 and all(j in range(len(T)) for j in row)
                     for row in T)
    p=0
    for length in range(1,maxdepth+1):
        for w in product(range(4),repeat=length):
            f=list(range(len(T)))
            for letter in w:
                f=[T[q][letter] for q in f]
            p=gcd(p,length*exponent(f))
            if p==1:return p
    return p

if __name__=="__main__":
    if len(sys.argv)>1:
        with open(sys.argv[1]) as h:
            print(check(json.load(h)))
    else:
        normal=[[0,0,1,0],[1,0,1,1]]
        # Same comparator with a redundant counter.
        phase=[[2*z+1-i for z in row] for row in normal for i in range(2)]
        assert check(normal)==1 and check(phase)==2
        print("natural 1, natural with redundant counter 2")
