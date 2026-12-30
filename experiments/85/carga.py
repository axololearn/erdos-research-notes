"""Local witnesses and threshold inequalities on the regular graph of minimo.py."""
from collections import Counter
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
import runpy

with redirect_stdout(StringIO()):
    test = runpy.run_path(str(Path(__file__).with_name("minimo.py")))
N, B, n = (test[k] for k in ("g", "B", "n"))
q = len(N[0])
F = [N[x] & B[x] for x in range(n)]
D = [B[x] - N[x] for x in range(n)]
T = [N[x] - F[x] for x in range(n)]
checks = equal = 0
for x in range(n):
    if len(D[x]) + 1 != len(T[x]) or len(T[x]) % 2:
        raise ArithmeticError("partition")
    for y in T[x]:
        if len(T[x]) + len(T[y]) < q + 2:
            raise ArithmeticError("load")
        equal += len(T[x]) + len(T[y]) == q + 2
        checks += 1
        occupied = set()
        for r in F[y]:
            choices = N[r] & D[x]
            if not choices or choices & occupied:
                raise ArithmeticError("transfer")
            occupied.update(choices)

print("vertices by triangular degree", sorted(Counter(map(len, T)).items()))
print("oriented edges checked", checks, "at equality", equal)
for a in range(1, q//2 + 1):
    Y = {i for i in range(n) if len(T[i]) < a}
    Z = {i for i in range(n) if len(F[i]) < a}
    if sum(len(T[i]) for i in Y) > sum(len(Z & N[i]) for i in Z):
        raise ArithmeticError("opposite")
    for y in range(n):
        if len(Y & N[y]) > len(Z & N[y]) + len(F[y]):
            raise ArithmeticError("pairing")
