"""Small supersaturation table for recursively x-separated deep splits."""


def minima(n):
    optimum = 2 ** (n - 2)
    cap = 2*n + 3
    # A profile is (polygon count, cup counts, cap counts).
    # Each coordinate in the two tuples is truncated at cap.
    one = (1,) + (0,)*(n-2)
    profiles = [[], [(0, one, one)]]

    for size in range(2, optimum+5):
        candidates = set()
        for a in range(1, size):
            b = size-a
            for old_a, cups_a, caps_a in profiles[a]:
                for old_b, cups_b, caps_b in profiles[b]:
                    count = old_a + old_b + sum(x*y for x,y in zip(cups_a, caps_b[::-1]))
                    if count >= cap:
                        continue
                    cups = tuple(min(cap, x+y+b*z) for x,y,z in
                                 zip(cups_a, cups_b, (0,) + cups_a))
                    caps = tuple(min(cap, x+y+a*z) for x,y,z in
                                 zip(caps_a, caps_b, (0,) + caps_b))
                    candidates.add((count, cups, caps))
        kept = []
        for c,U,V in sorted(candidates, key=lambda s: s[0]+sum(s[1])+sum(s[2])):
            if not any(d <= c and all(x <= y for x,y in zip(A+B, U+V))
                       for d,A,B in kept):
                kept.append((c,U,V))
        profiles.append(kept)
    return [min(c for c,_,_ in row) for row in profiles[optimum:]]


if __name__ == '__main__':
    assert __debug__
    for sides in range(5, 12):
        result = minima(sides)
        assert result == [0, 1, 2, sides+2, 2*sides+2]
        print(sides, *result)
