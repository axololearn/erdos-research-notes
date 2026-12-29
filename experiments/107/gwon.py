"""Check the JSON witnesses in J. Gwon's Zenodo archive 25493842."""
from itertools import combinations
import json
import sys
from zipfile import ZipFile
from testigos import area, chain


def inspect(record):
    n = record["n"]
    assert record["k"] == 6
    points = sorted(tuple(pair) for pair in record["points"])
    assert all(isinstance(c, int) for point in points for c in point)
    assert n == len(points) == len(set(points))
    assert all(area(a, b, c) != 0 for a, b, c in combinations(points, 3))
    h = sum(chain(choice) + chain(reversed(choice)) == 8
            for choice in combinations(points, 6))
    assert h == record["best"]
    return n, h


if __name__ == "__main__":
    assert __debug__
    with ZipFile(sys.argv[1]) as z:
        for name in sorted(z.namelist()):
            if name.endswith(".json"):
                print(name, *inspect(json.loads(z.read(name))))
