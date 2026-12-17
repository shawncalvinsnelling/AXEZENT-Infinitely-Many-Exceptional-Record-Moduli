"""Independent orbit census. Python 3.11+. No imports from verify.py."""
import csv
from collections import Counter
from math import gcd
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def require(ok, context):
    if not ok:
        raise ValueError(context)


def census(n):
    squares = {x*x % n for x in range(n)}
    units = {x*x % n for x in range(n) if gcd(n,x) == 1}
    centers = Counter(d*d % n for d in range(1,n+1) if n % d == 0)
    # Check normalization over all square centers, including zero.
    require({e*u % n for e in centers for u in units} == squares, n)
    fold = [min(i,n-i) for i in range(n)]
    configs = set()
    repeated = 0
    for e, multiplicity in centers.items():
        steps = [x for x in range(1,(n+1)//2)
                 if (e+x) % n in squares and (e-x) % n in squares]
        allowed = set(steps)
        for j,x in enumerate(steps):
            for y in steps[:j]:
                r, s = fold[x+y], x-y
                if r in allowed and s in allowed and len({x,y,r,s}) == 4:
                    configs.add((e,x,y))
                    repeated += multiplicity
    distinct = len(configs)
    # Partition the normalized configurations by actual unit-square orbits.
    # Only images landing back in the divisor-center set need deletion.
    classes = 0
    maps = {}
    while configs:
        e,x,y = configs.pop()
        classes += 1
        if e not in maps:
            maps[e] = [(u,u*e % n) for u in units if u != 1 and u*e % n in centers]
        for u,z in maps[e]:
            a,b = fold[u*x % n],fold[u*y % n]
            configs.discard((z,a,b) if a>b else (z,b,a))
    return classes,distinct,repeated


def main():
    with (ROOT/'counts.csv').open() as stream:
        rows = list(csv.reader(stream))
    require(rows[0] == ['n','B','C'] and len(rows) == 1458, 'CSV shape')
    counts = {}
    for n in range(2,1459):
        a,b,c = counts[n] = census(n)
        require([n,b,c] == list(map(int,rows[n-1])) and a <= b <= c, n)
    for k in range(1,7):
        hs = [3**t for t in range(k-1,0,-2)]
        for n,expected in [(3**k,sum((h-3)*(h-5)//8 for h in hs)),
                           (2*3**k,sum((h-3)**2 for h in hs))]:
            require(counts[n] == (expected,)*3, n)
    for end in [486,1458]:
        previous = [max((counts[n][j],n) for n in range(2,end)) for j in range(3)]
        require(all(previous[j][0] < counts[end][j] for j in range(3)), end)
        print('n, (A,B,C), earlier (maximum, modulus) per convention:',end,counts[end],previous)
    for n in [29,362,386,1250,1402]:
        print(n, counts[n])
    print('All 1457 rows agree for B and C. All 12 family values agree for A, B and C.')


if __name__ == '__main__':
    main()
