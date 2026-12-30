"""Necessary tests on every undirected circulant leave at order 64."""
from collections import Counter
from itertools import combinations
from math import gcd, isqrt

q = 8
n = q*q
statistics = Counter()
for row in combinations(range(1,n//2),q//2-1):
    S = {0,n//2}|set(row)|{n-a for a in row}
    N = n
    while all((x+N//2)%n in S for x in S):
        N //= 2
    T = {x%N for x in S}
    o = sum(x%2 for x in S)
    if len(T)==1:
        statistics["cliques"] += 1
        continue
    h = gcd(N,*(x for x in T if (x+N//2)%N not in T))
    if h==1:
        statistics["primitive"] += 1
        continue
    if o%4:
        raise ArithmeticError("odd steps must come in fours")
    if isqrt(2*o)**2!=2*o:
        statistics["sign"] += 1
        continue
    components=gcd(*S,n)
    if components<2:
        raise ArithmeticError("connected survivor")
    statistics["remaining",components,N,h] += 1

print(sum(statistics.values()))
for key,value in statistics.items():
    print(key,value)
