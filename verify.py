"""Reproduce the upper bounds and exact family tests with Python 3.9+."""
import csv
from collections import Counter
from itertools import product
from pathlib import Path


def check(condition, detail):
    if not condition:
        raise ValueError(detail)


def count(n):
    squares = {x*x % n for x in range(n)}
    centers = Counter(d*d % n for d in range(1, n+1) if n % d == 0)
    distinct = repeated = 0
    for e, multiplicity in centers.items():
        # Route 1. Reconstruct the array from unordered opposite corner pairs.
        pairs = [(x, (2*e-x) % n) for x in squares
                 if (2*e-x) % n in squares and x < (2*e-x) % n]
        direct = 0
        for i, (x, w) in enumerate(pairs):
            for y, z in pairs[:i]:
                cells = {x, y, z, w, e, (3*e-x-y) % n, (3*e-x-z) % n,
                         (3*e-y-w) % n, (3*e-z-w) % n}
                direct += len(cells) == 9 and cells <= squares

        # Route 2. Test center differences, excluding forbidden coincidences.
        steps = [a for a in range(1, (n+1)//2)
                 if (e+a) % n in squares and (e-a) % n in squares]
        valid = set(steps) | {n-a for a in steps}
        offsets = sum(1 for a in steps for b in steps
                      if b < a and a+b in valid and a-b in valid
                      and 2*a+b != n and a+2*b != n and 2*b != a)
        check(direct == offsets, (n, e, direct, offsets))
        distinct += direct
        repeated += direct * multiplicity
    return distinct, repeated


def family(k, even):
    total = 0
    for t in range(k-1, 0, -2):
        h = 3**t
        total += (h-3)**2 if even else (h-3)*(h-5)//8
    return total


def main():
    rows = [(n, *count(n)) for n in range(2, 1459)]
    check(rows[-1] == (1458, 58176, 58176), rows[-1])
    for col in (1, 2):
        best = max((row[col], row[0]) for row in rows[:-1])
        check(best == (32460, 1402), best)
    for k in range(1, 7):
        for even in (False, True):
            n = (2 if even else 1)*3**k
            expected = family(k, even)
            check(rows[n-2] == (n, expected, expected), (n, expected))
    # Check the stripped offset counts without the forbidden-line formulas.
    for t in range(1, 7):
        h = 3**t
        for modulus, expected in ((h, (h-3)*(h-5)//8), (2*h, (h-3)**2//2)):
            actual = sum(1 for a in range(1, (modulus+1)//2) for b in range(1, a)
                         if len({(i*a+j*b) % modulus
                                 for i, j in product((-1, 0, 1), repeat=2)}) == 9)
            check(actual == expected, (modulus, actual, expected))
    with Path(__file__).with_name("counts.csv").open(newline="") as src:
        check(list(csv.reader(src)) == [["n", "B", "C"]] +
              [list(map(str, row)) for row in rows], "CSV mismatch")
    print("PASS: 1457 moduli, two counts per center, 12 family checks, 12 offset checks")
    print("Earlier maximum B and C: 32460 at 1402. At 1458: 58176.")


if __name__ == "__main__":
    main()
