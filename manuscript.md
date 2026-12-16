# Infinitely many exceptional record moduli for magic squares of squares

**Shawn Calvin Snelling · AXEZENT AI Research**  
Preprint 1.0.1 · [Typeset paper](manuscript.pdf) · [Verification data](counts.csv) · [Citation](CITATION.cff)

## Question and conventions

O. M. Cain, Gaussian Integers, Rings, Finite Fields, and the Magic Square of Squares, [arXiv:1908.03236v2](https://arxiv.org/abs/1908.03236v2), Algorithm 8.1, Observation 9.2 and Conjecture 9.2, pp. 13–14, asks whether the strict records outside a fixed list must be of the form 2p for p prime congruent to 1 modulo 4. The table already includes 486 although it is absent from the list of seven exceptions. The stronger question is whether any finite list can work.

A valid array modulo n has nine distinct entries in the set of squares, including zero as a permitted value. All eight lines have the same sum. The lines are the three rows, three columns and two principal diagonals. Consider the following three counts.

* A(n) counts equivalence classes under multiplication of every entry by u² for u a unit, and the eight rotations/reflections.
* B(n) counts arrays modulo rotations/reflections only, with the center restricted to the set E(n) of distinct residues d² for d dividing n. This is the direct distinct-center reading of Algorithm 8.1, which chooses two unordered opposite pairs without orienting them. It need not remove every scaling duplication.
* C(n) uses the same convention as B but sums once for every divisor d, allowing repetitions of the same center. This gives a conservative upper bound if the divisor loop is read literally.

A(n) ≤ B(n) ≤ C(n). Indeed a square center r² can be normalized to gcd(r,n)² since r is its gcd times a unit modulo n. To see this choose a unit congruent to r/gcd(r,n) modulo n/gcd(r,n) by avoiding the remaining prime factors via CRT. Scaling by its inverse squared gives the stated center. If arbitrary units are instead allowed to relate two arrays of squares, the equivalence does not change. On each prime-power component take a nonzero entry of least valuation v. The unit relating it to a square must itself be a square modulo p^(k−v) after cancellation. A unit square agreeing to that precision has the same action on the entire array. Components identically zero impose no restriction. Combine by CRT.

**Theorem.** For each of A, B and C, infinitely many strict records lie outside the proposed form 2p. For A and B one also has, for k ≥ 1,

    A(2·3^k) = B(2·3^k) = Σ (3^t − 3)²,

where t runs through k−1,k−3,… while t ≥ 1. For all three conventions 1458 is a strict record. The infinite conclusion is independent of the finite computation below.

## Exact construction and count

Writing e for the center, adding the four lines through it yields 4s=3s+3e, where s is the common sum. Therefore s=3e. All possible arrays consist of e plus the offsets

    a     −a−b     b
    b−a     0     a−b
    −b     a+b    −a

Distinctness means all nine values i a + j b, i,j in {−1,0,1}, are distinct. Dihedral symmetry acts as independent sign changes and interchange of a and b. This action is free on valid ordered pairs. Each orbit is uniquely represented by 0 < b < a < n/2.

Modulo 3 the only squares are 0 and 1. If the center is 0 modulo 3 then every opposite pair summing to 0 modulo 3 consists of zeros, hence all entries are multiples of 9 as squares (with the evident zero interpretation at precision one). If e is 1 modulo 3, all entries are 1 modulo 3. Every residue 1 modulo 3 lifts as a square at every higher precision by simple-root lifting.

For n=2·3^k classify centers by their parity and their valuation 2j<k at 3. A center zero modulo 3^k forces the entire component to vanish by repeated descent, precluding nine distinct entries modulo n. Otherwise the same descent and division by 9 at each step show that the allowable offsets a and b are exactly the multiples of 3^(2j+1). Conversely such offsets work because after division by 3^(2j) all entries are 1 modulo 3. The factor 2 imposes no square condition.

Each parity and valuation gives just one center in E(n), from d=3^j or 2·3^j. The stabilizer of this center multiplies entries by 1 modulo 3^(k−2j), hence acts trivially since all entries are divisible by 3^(2j) in that component. It also acts trivially modulo 2. This proves equality of A and B. For C, extra divisors producing the zero 3-component contribute nothing.

After stripping the common offset factor, distinctness is tested modulo 2h with h=3^(k−2j−1). For h=1 there are no solutions. For h ≥ 3 count the pairs 0 < b < a < h. Sign classes of a,b,a+b,a−b must be distinct and avoid 0,h. Checking their pairwise equalities up to sign gives exactly four forbidden lines:

    a+b=h,   a=2b,   2a+b=2h,   a+2b=2h.

Their respective counts are (h−1)/2, (h−1)/2, h/3−1, (h−3)/6. The only overlap is a=2h/3,b=h/3 on the first two lines. Indeed the second and third would require 5 dividing h. The other crossings are on the boundary or require even h. Subtracting the union from (h−1)(h−2)/2 leaves (h−3)²/2. The two center parities double this. Summing over j gives the formula.

In particular, for k ≥ 2 the count at n=2·3^k is at least (3^(k−1)−3)² = n²/36 − n + 9.

## Extension to odd moduli and growth rates

For n = 3^k the same descent has only one center per valuation and the reduced modulus is h rather than 2h. For h = 1 no square is possible. Otherwise h is an odd multiple of three. The representatives satisfy 0 < b < a ≤ (h−1)/2. The forbidden equations are now a=2b, 2a+b=h and a+2b=h. Their counts are respectively

    floor(h/4),   (h−1)/2 − h/3,   h/3 − 1 − floor(h/4).

They are disjoint. A common point would require a=b or h divisible by 4 or 5. Subtracting their total from the number of pairs gives (h−3)(h−5)/8. Thus, with the same positive t as above,

    A(3^k) = B(3^k) = C(3^k) = Σ (3^t−3)(3^t−5)/8.

For example, at k=6 the summands are 7140, 66 and 0, giving 7206. The exact formulas also determine two limiting constants. The sum of the leading terms 9^t is 9^(k−1) times a truncated geometric series with ratio 1/81, because t decreases by **two** at every step. The remaining terms total O(3^k). Consequently

    A(3^k)/(3^k)^2 → 9/640,
    A(2·3^k)/(2·3^k)^2 → 9/320.

These limits concern the growth of counts along two subsequences. They do not give a proportion of moduli that set records.

## Short proof for genuine scaling classes

For p ≡ 1 mod 4 prime normalize the center modulo p to zero or one. At center one, both 1+a and 1−a must be squares. The number of such a is at most p/4+2. Indeed outside a=±1 sum (1+χ(1+a))(1+χ(1−a))/4, with χ the quadratic character. The two linear character sums vanish and the quadratic sum is −1. Restore at most two endpoints. For each of a,b there are two possible lifts modulo 2p, with two choices of center parity. The factor eight cancels the eight orientations. At center zero a must be a nonzero square modulo p because a=0 there would force a=−a modulo 2p. Normalize it to one. This leaves at most 8p ordered possibilities including parities. Thus

    A(2p) ≤ (p/4+2)² + 8p.

This is at most (2p)²/64 + O(p). Since 1/64 < 1/36, the values at 2·3^k eventually dominate all allowed indices up to that point.

## Frequency estimate for the divisor-center algorithm

Even if the algorithm retains redundant scalings, the record conclusion survives. At n=2p the four centers have the two parities for each of the normalized values 0,1 modulo p. In fact the divisor 2 yields 4, which we send to 1 by a unit-square scaling modulo p preserving parity via CRT. Each ordered pair modulo p has four lifts. After dividing by eight orientations, each center type contributes at most its number of ordered pairs modulo p.

At center zero a,b,a+b,a−b must be nonzero squares modulo p, since any zero would give equal opposite entries modulo 2p. Fix a. With x=b/a, the three elements x,1+x,1−x are squares. Bounding by the sum of the products of their three factors (1+χ)/2 gives at most p/8+O(√p) ratios, by the quadratic character sum for each pair and the Weil bound 2√p for the squarefree cubic. There are (p−1)/2 choices of a, hence at most p²/16+O(p^(3/2)) pairs.

At center one set D={a : 1±a are squares}, and f=1_D. The additional condition 1+a+b square bounds the number of pairs by

    |D|²/2 + |D|/2 + (1/2) Σ f(a) f(b) χ(1+a+b).

The second term covers zero. In the unnormalized additive Fourier convention, the transform of χ has absolute value √p away from zero and is zero at zero. Fourier inversion bounds the absolute value of the double sum by √p times Σ |f̂(r)|²/p = √p |D|, by Parseval. This is the finite convolution step. Since |D| ≤ p/4+2, the contribution is at most p²/32+O(p^(3/2)). Combining both center types yields

    B(2p) = C(2p) ≤ 3(2p)²/128 + O(p^(3/2)).

As 3/128 < 1/36, the comparison still holds. Standard inputs are the elementary Gauss sum, Parseval and the Weil character sum estimate for a squarefree cubic. For the character bound see Lidl and Niederreiter, *Finite Fields*, Theorem 5.41. The genuine scaling proof above needs no cubic estimate.

## From bounds to records

For any of the three counts and X=2·3^k, the maximum over allowed indices 2p ≤ X is at most 3X²/128+O(X^(3/2)), uniformly. The value at X exceeds that bound for large k and eventually exceeds the values on any fixed finite exceptional list. Choose the least index attaining the overall maximum through X. It is a strict record outside the allowed set and outside the chosen finite list. This proves infinitude, without asserting that every 2·3^k is a record.

## Finite verification of 1458

At 1458 the formula yields 240²+24²+0² = 58176. For 2 ≤ n < 1458 the maximum C(n) is 32460 at n=1402, as checked by the two methods in [verify.py](verify.py). B(n) has the same earlier maximum. Therefore all earlier A(n) are at most 32460. The proof concerns modular squares only. It makes no assertion about a magic square of nine distinct integer squares, global novelty or publication status.

## Research methods

Shawn Calvin Snelling led the research using AXEZENT’s AI tools, algorithms and research frameworks. AI assistance included mathematical derivations, manuscript preparation and computational verification. The [AXZ Research Atlas](https://github.com/shawncalvinsnelling/axz-research-atlas/blob/main/PROVED_RESULTS.md) describes the centered difference construction.
