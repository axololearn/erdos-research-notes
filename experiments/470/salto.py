"""Check the seed and a non-vacuous primitive instance for the interval lemma."""
from math import isqrt

x = 1
for a in range(1,1156):
    if 1155 % a == 0:
        x |= x << a
    if a == 1154:
        assert x.bit_length() == 1150
        assert [r for r in range(1150) if not (x >> r) & 1] == [2,1147]
holes = [r for r in range(2305) if not (x >> r) & 1]
assert holes == [2,1147,1150,1151,1152,1153,1154,1157,2302]
assert all(x >> (3*(j+k)) & 1 for j in range(376) for k in [*range(9),385])
print("missing", holes)

p = 1000003
n, sigma, t = 1155, 2304, 0
sieve = bytearray([1]) * (2*p+1)
for d in range(2,isqrt(2*p)+1):
    if sieve[d]:
        sieve[d*d::d] = bytes(1+(2*p-d*d)//d)
assert sieve[p]
for q in range(p,2*p+1):
    if not sieve[q]:
        continue
    assert sigma < 2*n
    n *= q
    sigma *= q+1
    t += 1
    if sigma > 2*n:
        assert sigma-2*n >= 3700*p
        print("P, last, t, bits of n, bits of excess",p,q,t,n.bit_length(),(sigma-2*n).bit_length())
        break
else:
    raise AssertionError("no instance")
