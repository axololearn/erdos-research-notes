"""Verify the 15 constraints and the extremal affine space in the binary model."""
from collections import Counter
from itertools import combinations
from pathlib import Path

if not __debug__:
    raise RuntimeError("Use Python with assertions enabled")


def check_parity(note):
    directions = [0, 1, 2, 4, 8, 15]
    colors = [0, 14, 3, 8, 15, 1, 13, 5, 4, 7]
    triples = [{i, (i+1) % 5, 5} for i in range(5)]
    triples += [{i, (i+1) % 5, (i+3) % 5} for i in range(5)]
    count = Counter()
    pairs = []
    for u, v in combinations(range(6), 2):
        h, j = [t for t, T in enumerate(triples) if {u, v} <= T]
        assert directions[u] ^ directions[v] == colors[h] ^ colors[j] != 0
        pairs.append(f"{h}{j}")
        for i in u, v:
            for c in h, j:
                count[i, c] += 1
    assert len(pairs) == 15 and len(count) == 30 and set(count.values()) == {2}
    assert "| hl | " + " | ".join(pairs) + " |" in note
    print("parity", len(pairs), len(count), sorted(set(count.values())))


def check_model(note):
    table = [list(map(int, row)) for row in note.split("~~~")[1].strip().splitlines()]
    assert len(table) == 16 and all(len(row) == 16 for row in table)
    assert all(set(row) <= {0, 1} for row in table)
    hist = Counter()
    rows = [{} for _ in range(32)]
    for c in range(16):
        for i in range(16):
            r = 2*i+table[c][i]
            y = c ^ i
            assert y not in rows[r]
            rows[r][y] = c
        for i, j in combinations(range(16), 2):
            z = c ^ i ^ j
            if c < z:
                changes = sum(table[c][b] != table[z][b] for b in (i, j))
                hist[changes] += 1
    assert hist == {1: 896, 2: 64}
    assert all(len(row) == len(set(row.values())) for row in rows)
    assert all({row[y] for row in rows if y in row} == set(range(16)) for y in range(16))
    full = 0
    for a, b in combinations(rows, 2):
        for y, z in combinations(a.keys() & b.keys(), 2):
            assert len({a[y], a[z], b[y], b[z]}) == 4
            full += 1
    print("dimension 4", sorted(hist.items()), "full rectangles", full)


if __name__ == "__main__":
    note = (Path(__file__).resolve().parents[2] / "notes/810/desplazamientos.md").read_text(encoding="utf8")
    check_parity(note)
    check_model(note)
