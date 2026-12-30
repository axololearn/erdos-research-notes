"""Check both endpoints of every interval and optionally emit Lean witness terms."""
from pathlib import Path
from fractions import Fraction
import sys


def value(pt, t):
    x, y = pt
    return t.denominator*(x*x+y*y)+2*t.numerator*(x+y)


def check():
    left = Fraction(0)
    upper = 0
    rows = []
    for line in Path(__file__).with_name("doce.dat").read_text().splitlines():
        r, *fields = line.split()
        right = Fraction(r)
        assert left < right <= 1
        pairs = [tuple(map(int, p.split(","))) for p in fields]
        assert all(1 <= y < x for x, y in pairs)
        points = sorted(pairs + [(y, x) for x, y in pairs])
        assert len(points) == len({p[0] for p in points}) == 12
        low = []
        for t in (left, right):
            a = [value(p, t) for p in points]
            assert max(a) - min(a) <= t.denominator
            low.append(min(a))
        upper = max(upper, points[-1][0])
        rows.append((left, right, *low, points))
        left = right
    assert left == 1
    return rows, upper


def lean(rows, step=8):
    def rat(t):
        return f"({t.numerator},{t.denominator})"
    def pp(p):
        return f"({p[0]},{p[1]})"
    names = []
    for i in range(0, len(rows), step):
        chunk = rows[i:i+step]
        name = "block" + str(i // step + 1)
        terms = []
        for a, b, lo, hi, pts in chunk:
            ps = ",".join(map(pp, pts))
            terms.append(f"({rat(b)},{lo},{hi},[{ps}])")
        print("def " + name + " : List Row := [")
        print(",\n".join("  "+t for t in terms)+"]\n")
        print("set_option maxRecDepth 8192 in")
        print("set_option maxHeartbeats 2000000 in")
        print(f"theorem {name}_ok : reaches {rat(chunk[0][0])} {rat(chunk[-1][1])} :=")
        print(f"  part {name} (by decide) (by decide +kernel)\n")
        names.append(name+"_ok")
    while len(names)>1:
        names = [f"(step {names[j]} {names[j+1]})" if j+1<len(names) else names[j]
                 for j in range(0,len(names),2)]
    print("theorem cover : reaches (0,1) (1,1) :=\n  "+names[0]+"\n")


if __name__ == "__main__":
    rows, upper = check()
    if "--lean" in sys.argv:
        lean(rows)
    else:
        print("closed intervals", len(rows), "union", rows[0][0], rows[-1][1])
        print("ordered positive pairs per interval", len(rows[0][-1]))
        print("largest coordinate", upper)
