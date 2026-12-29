"""Cross-check the two prime tables and optionally rerun all four verifiers."""
import argparse
from pathlib import Path
import re
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
EXPECTED = {59: [9099507, 18199012], 67: [128207979, 256415956]}


def tables():
    lean = (ROOT / "lean/Erdos/P475Data.lean").read_text()
    for p, expected in EXPECTED.items():
        q = sorted({a*a % p for a in range(1, p)})
        match = re.search(rf"def Q{p} .*? := \[([\d,]+)\]", lean)
        assert match and list(map(int, match[1].split(","))) == q
        assert [x for x in range(1, p) if pow(x, (p-1)//2, p) == 1] == q
        assert set(q).isdisjoint(p-x for x in q)
        assert len(q)*2 == p-1 and sum(q) % p == 0
        print("p =", p, "verified Q in Lean against squares and Euler's criterion")
    dp = subprocess.check_output([sys.executable, HERE/"comprobar-doslistas.py"], text=True)
    rows = [tuple(map(int, line.split()[:3])) for line in dp.splitlines()]
    assert rows == [(p, i, n) for p in EXPECTED for i, n in enumerate(EXPECTED[p])]
    print("DP cardinalities and mask rotations passed", rows, flush=True)


def execute(compiler, workers):
    with tempfile.TemporaryDirectory() as d:
        def run(name, *args):
            exe = Path(d)/name
            if not exe.exists():
                subprocess.run([compiler, "-std=c++17", "-pthread", "-O3", "-Wall", "-Wextra",
                                str(HERE/(name+".cpp")), "-o", str(exe)], check=True)
            print("Running", name, *args, flush=True)
            out = subprocess.check_output([str(exe), *map(str, args)], text=True)
            print(out.rstrip(), flush=True)
            assert out.rstrip().endswith("OK") and "failure" not in out
            return out
        first = run("espejo")
        assert list(map(int, re.findall(r"tested=(\d+)", first))) == EXPECTED[59]
        assert re.findall(r"pairs (\d+), direct (\d+)", first) == [
            ("142", "142"), ("150092", "30961")]
        second = run("retroceso")
        assert list(map(int, re.findall(r"family \d total (\d+)", second))) == EXPECTED[59]
        assert re.findall(r"exceptional (\d+)", second) == ["46", "7572"]
        for family, direct in enumerate([16, 25930]):
            third = run("doslistas", family, workers)
            assert f"family {family} total {EXPECTED[67][family]} early " in third
            assert f"direct {direct} OK" in third
        fourth = run("directo67", workers)
        assert list(map(int, re.findall(r"family \d total (\d+)", fourth))) == EXPECTED[67]
        assert re.findall(r"direct (\d+) OK", fourth) == ["90", "42328"]
    print("All four path searches passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python without optimization.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--all", action="store_true", help="also run the C++ path searches")
    parser.add_argument("--workers", type=int, choices=range(1, 5), default=4)
    parser.add_argument("--cxx", default="c++")
    opts = parser.parse_args()
    tables()
    if opts.all:
        execute(opts.cxx, opts.workers)
