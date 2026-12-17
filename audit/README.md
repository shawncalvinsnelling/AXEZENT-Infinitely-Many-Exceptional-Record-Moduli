# Audit of exceptional record moduli · Conjecture 9.2

**Finding.** The new census supports the two finite counterexamples under all three stated conventions. The growth comparison survives the checks below. The main qualification is the meaning of “up to scaling”. The manuscript gives a robust answer by separating three counts. It should not attribute a particular implementation to Cain without further evidence. This AI-assisted audit is not external peer review or a claim of historical priority.

Audited [v1.0.1](https://doi.org/10.5281/zenodo.25304367) using repository revision `dc3eed477fe2ba5526083a92a1cb66997d492f41`. See [Cain, Algorithm 8.1 and §9](https://arxiv.org/pdf/1908.03236v2#page=13), [the manuscript](../manuscript.pdf), [online proof](../manuscript.md) and [Parker audit](https://github.com/shawncalvinsnelling/AXEZENT-Complete-Classification-of-Parker-Residue-Rings/tree/main/audit).

## What changes when scaling is taken literally?

All columns identify rotations and reflections. A also identifies unit-square scalings. B uses distinct divisor-square centers. C counts with divisor multiplicity.

| n | A | B | C |
|---:|---:|---:|---:|
| 29 | 1 | 7 | 7 |
| 362 | 144 | 2,256 | 2,256 |
| 386 | 192 | 2,260 | 2,260 |
| 486 | 6,120 | 6,120 | 6,120 |
| 1,250 | 15,004 | 21,884 | 31,884 |
| 1,402 | 1,836 | 32,460 | 32,460 |
| 1,458 | 58,176 | 58,176 | 58,176 |

Before 486 the A peak is 744 at 243 and the B and C peak is 3,860 at 482. Before 1,458 the A peak is 15,004 at 1,250 and the B and C peak is 32,460 at 1,402. Both new indices exceed every prior value and have composite halves. Neither occurs in the seven exceptions. The finite disproof survives even if the asymptotic argument is set aside.

**Source discrepancy.** Observation 9.2 prints 2,262 at 362 followed by 2,260 at 386, incompatible with a strict increase. The two original enumeration routes and the new census give B=C=2,256 at 362. The 29 row also distinguishes B from A. Cain's algorithm uses a set union and unordered pairs, and a literal count with repetitions can overcount. The Sage repository cited as [11] returned 404 during the audit. The cause of the discrepancy remains unresolved. No part of the new record check depends on that printed table.

## Adversarial review by dependency

### 1. Symmetries and normalization

The four center lines sum to the total grid sum plus 3e. Subtracting the three rows leaves s=3e over any commutative residue ring. Taking the two upper corners determines all remaining entries without division. The eight dihedral symmetries act as the eight signed permutations of a,b. A fixed configuration under a nonidentity symmetry would repeat entries. Thus each orbit admits exactly one ordering 0 < b < a < n/2. If all orientations were retained before quotienting by scalings, freeness after quotienting would require a separate argument. The results here use the manuscript's conventions.

For e=r² and d=gcd(r,n), choose u congruent to r/d modulo n/d and 1 at every prime dividing n but missing from n/d. These congruences are compatible and u is a unit, including when d=n. This puts e into E(n) and gives A ≤ B ≤ C. For an arbitrary unit relating two square arrays locally, take a nonzero entry of minimal valuation v. Its valuation is even. Cancel p^v in the two squares, then divide by a unit square to see that the multiplier is a square modulo p^(k−v). Lift a representative of the root to a unit at precision k. Its square acts identically on every cell because each has valuation at least v. No Hensel lifting at 2 is required. Zero components are free. CRT recombines the units.

### 2. Descent and orbit stabilizers

Modulo three, opposite residues must both be the center because the square set is {0,1}. A zero center modulo three forces square roots divisible by three. At precision at least two one may divide the entries by nine and reduce the precision by two. At precisions one and two the zero component vanishes. Repetitions during descent cause no difficulty. A center vanishing at full precision therefore leaves at most two distinct entries in the doubled family.

For valuation 2j < k, descent forces offsets divisible by 3^(2j+1). Conversely the reduced entries are 1 modulo 3 and lift via the simple root 1. Parity is unrestricted. Each valuation and parity gives exactly one divisor-square representative. A unit-square multiplier fixing the center is 1 modulo 3^(k−2j) and so fixes every cell. This also rules out extra identifications from a scaling followed by a rotation. Repeated zero-component centers contribute nothing. Hence A=B=C on both families.

### 3. Forbidden lines and exact counts

After cancellation put h = 3^t. At h=1 there are too few residues. Otherwise h=6j+3. For 0 < b < a < n/2 the four folded sign representatives are a,b,a−b,min(a+b,n−a−b). Only the last can hit the even antipode. Comparing all six pairs leaves precisely the tests in Lean's `forbidden`.

- For n=2h the antipode and a=2b each cost (h−1)/2. For 2a+b=2h take 2h/3 < a < h. For a+2b=2h take h/2 < b < 2h/3. These cost 2j and j. Only the antipode and doubling lines intersect, at (2h/3,h/3). The apparent crossing with 2a+b=2h would require 5 dividing h. Deduct the union from (h−1)(h−2)/2 to obtain (h−3)²/2 per parity.
- For n=h the antipode is absent. With f=floor(h/4), a=2b costs f. The next two lines cost j and 2j−f by h/3 < a ≤ (h−1)/2 and h/4 < b < h/3 respectively. These do not overlap. The remainder is (h−3)(h−5)/8. At h=3 both formulas vanish.

The exponents decrease by two. Leading terms sum with ratio 1/81. The missing tail is bounded and the linear terms total O(3^k). Thus the limits are 9/640 and 9/320 for the odd and doubled families, respectively. These are count ratios, not record densities.

### 4. Prime comparison with explicit constants

Write p ≡ 1 mod 4, p prime, and t = ceil(√p). Modulo 2p the four divisor centers realize two parities each for zero and a nonzero square modulo p. Normalize 4 by an odd unit lifting the inverse of 2. Two center parities and four offset lifts cancel eight orientations in an upper bound. A zero projected offset would make opposite entries equal even after lifting, since twice any multiple of p vanishes modulo 2p.

For A at center zero, scale a to 1 modulo p. The remaining choices of b, parities of a,b and the center give at most 8p ordered representatives. For center one, D consists of x with 1±x square. The quadratic sum is −1 since χ(−1)=1. Removing and restoring the endpoints gives |D| ≤ p/4+2. Thus A ≤ (p/4+2)²+8p. This suffices for A without the cubic estimate.

For B and C let Z,Y denote the contributions of the two center types. At zero, x=b/a requires x,1+x,1−x all nonzero squares. Only on this restricted set does the product of three character weights divided by eight count exactly one. Elsewhere it is nonnegative, sufficient for an upper bound. Each quadratic sum costs one and the cubic costs at most 2√p by the squarefree Weil bound (roots 0, ±1 are distinct). Multiplication by (p−1)/2 yields

    16 Z ≤ p(p+3+2t).

At one, allow the zero endpoint of 1+a+b by adding |D|/2. As a separate check of the Fourier step, put g(a)=Σ_{b∈D}χ(1+a+b). Expanding the second moment over the whole field gives Σ g(a)² = p|D|−|D|². Diagonal pairs contribute p−1 and distinct shifts contribute −1 by the quadratic identity. Cauchy–Schwarz now gives |Σ_{a∈D}g(a)| ≤ √p |D|. This proves the same bound without a Fourier normalization convention. Consequently

    32 Y ≤ (p+8)² + 4(1+t)(p+8).

These estimates are uniform. Expanding gives 32(Z+Y) ≤ 3p²+26p+96+8pt+32t ≤ 3p²+162pt. For 2p ≤ X, take E=5832pt. Then 1152R(2p) ≤ 27X²+E and E² ≤ 4·5832² X³. The constants are deliberately loose.

### 5. Quantifiers and finiteness

At X=6h with h a positive power of three, R(X) ≥ (h−3)². Thus 1152R(X)+1152X ≥ 32X². Beyond a fixed threshold the error E is at most X², leaving a strict gap over every allowed index ≤ X. Choose X also larger than the maximum count on any prescribed initial interval. Take the earliest index attaining the maximum through X. It is a strict record outside the interval and outside the allowed family. This works for every interval. It does not assert that every doubled power of three is a record.

## Computation and trust boundary

[check.py](check.py) independently folds offsets, checks normalization on the full square set and explicitly partitions normalized configurations by unit-square action. It reproduced all 1,457 B and C rows and tested the three conventions against 12 family values. The original verifier passed. [Mutation tests](mutations.py) corrupt each CSV column separately. This is implementation diversity within the same mathematical parameterization.

[Proof.lean](Proof.lean) proves the centered equations over commutative rings, collision exclusions, intersection restrictions, inclusion-exclusion algebra and the implication from the stated lower and upper bounds to unbounded exceptional records. Compiled finite decisions establish strict records for the implemented B and C functions at 486 and 1,458 and check the action of normalized scalings at those endpoints. The orbit census for A runs in Python. The formal development does not prove that the counters equal the abstract orbit cardinalities, the full descent and line cardinalities, the character estimates or the limits. In particular `recordsFromCenters` explicitly assumes the family and center inequalities. This is partial formal verification.

DataCite and OpenAlex searches for “record moduli” with “magic squares” did not establish priority. A referee should check the meaning of scaling against any recovered original code and the character bounds above. The integer magic-square problem remains open here.

## Reproduce the audit

Use Linux, Python 3.11 or newer and Lean 4.24.0. The audit uses the standard libraries. With [elan](https://github.com/leanprover/elan) installed, the toolchain file inside this directory selects Lean. From the repository root run

```sh
sha256sum -c audit/SHA256SUMS
sh audit/run.sh
```

The [hash list](SHA256SUMS) pins the reviewed inputs. The runner compares Python output against [results.txt](results.txt), runs negative controls in temporary copies and elaborates all Lean declarations. See the [captured run](run.log) for theorem dependencies. The audit ran on Linux with Python 3.12.14. No theorem uses a placeholder or a project-defined axiom. Lean's `native_decide` relies on the compiler and runtime, visible as `Lean.trustCompiler` and `Lean.ofReduceBool`. The algebraic arguments use ordinary kernel checking. The main README gives separate instructions for the original programs.
