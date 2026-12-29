"""Check imports, build, audit transitive axiom use and replay all proof terms."""
from collections import Counter
from pathlib import Path
import os
import re
import subprocess

ROOT = Path(__file__).resolve().parent


def run(*cmd):
    print("+", *cmd, flush=True)
    return subprocess.run(cmd, cwd=ROOT, text=True, stdout=subprocess.PIPE,
                          check=True).stdout


def check_set(stage, names, expected):
    got = set(names)
    if got != expected or len(got) != len(names):
        raise SystemExit(f"{stage}: missing {expected - got}, extra {got - expected}, "
                         f"repeated {len(names) - len(got)}")


def main():
    os.environ.setdefault("LEAN_NUM_THREADS", "2")
    modules = {"Erdos"} | {".".join(f.relative_to(ROOT).with_suffix("").parts)
                            for f in (ROOT / "Erdos").rglob("*.lean")}
    check_set("imports", re.findall(r"^import (Erdos\.[\w.]+)$",
                                    (ROOT / "Erdos.lean").read_text(), re.M),
              modules - {"Erdos"})
    print(run("lake", "env", "lean", "--version").strip())
    print(run("lake", "build", "Erdos").strip())
    audit = run("lake", "env", "lean", "Audit.lean")
    check_set("axiom audit", re.findall(r"^MODULE ([\w.]+)$", audit, re.M), modules)
    counts = Counter(re.findall(r"^THEOREM Erdos\.P(\d+)", audit, re.M))
    summary = re.findall(r"^AUDITED (\d+) named public theorems in (\d+) project modules$",
                         audit, re.M)
    if summary != [(str(sum(counts.values())), str(len(modules)))] or not counts:
        raise SystemExit(f"Unrecognized audit report\n{audit[-1000:]}")
    print(audit.strip().splitlines()[-1])
    print("Public theorems by problem", sorted(counts.items()))
    replay = run("lake", "env", "leanchecker", "-v", "Erdos")
    check_set("kernel replay", re.findall(r"^replaying ([\w.]+)$", replay, re.M), modules)
    print(f"Replayed all {len(modules)} modules including the import file.")


if __name__ == "__main__":
    main()
