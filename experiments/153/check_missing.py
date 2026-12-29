"""Comprueba exhaustivamente las desigualdades de notes/153/diferencias.md."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
sets = windows = 0
for D in range(1, 18):
    for count in range(D):
        if (count+1)*(count+2) > 2*D:
            break
        for mid in combinations(range(1,D), count):
            A = (0,)+mid+(D,)
            n = len(A)
            diffs = {b-a for a,b in combinations(A,2)}
            if len(diffs)*2 != n*(n-1):
                continue
            sets += 1
            bound = Fraction()
            for L in range(1,D//3+1):
                windows += 1
                missing = 3*L-sum(d <= 3*L for d in diffs)
                left = sum(a<=L for a in A)
                right = sum(a>=D-L for a in A)
                f = Counter(a+i for a in A for i in range(L))
                energy = sum((f[x]-f[x-2*L])**2 for x in range(D+3*L))
                assert L*(left**2+right**2) <= 2*energy <= 4*L*(n-1+missing)
                if not (L & (L-1)):
                    bound += Fraction(L**2,20*n*n*(n+missing))
            S = sorted({a+b for a in A for b in A})
            assert Fraction(sum((u-v)**2 for u,v in zip(S,S[1:])),len(S)) >= bound
print('sets',sets,'windows',windows)
