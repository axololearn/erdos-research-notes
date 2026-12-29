"""Minimax for the comparison of degrees with an extra single coordinate token."""
from itertools import combinations
from functools import lru_cache


def token_game(n):
    edges = list(combinations(range(n), 2)) + [(0,)]
    mask = (1 << len(edges)) - 1
    start = (1,) + (0,) * (n-1)

    def step(bit, score):
        result = [-s for s in score]
        for i in edges[bit]:
            result[i] -= 1
        return tuple(result)

    @lru_cache(None)
    def val(mask, score):
        if not mask:
            return max(score)+min(score)
        return max(-val(mask ^ (1 << i), step(i, score))
                   for i in range(len(edges)) if (mask >> i) & 1)

    value = val(mask, start)
    moves = [e for i,e in enumerate(edges)
             if -val(mask ^ (1 << i), step(i, start)) == value]
    val.cache_clear()
    return value, moves


if __name__ == '__main__':
    for m in range(2, 7):
        print(m, *token_game(m), flush=True)
