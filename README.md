# Infinitely many exceptional record moduli for magic squares of squares

**Shawn Calvin Snelling · AXEZENT AI Research**  
Preprint for review · AI-assisted mathematics and code · Priority unverified

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Citation](CITATION.cff) · [Release v1.0.0](https://github.com/shawncalvinsnelling/AXEZENT-Infinitely-Many-Exceptional-Record-Moduli/releases/tag/v1.0.0) · [Review discussion](https://github.com/shawncalvinsnelling/AXEZENT-Infinitely-Many-Exceptional-Record-Moduli/issues/1) · [Automated checks](https://github.com/shawncalvinsnelling/AXEZENT-Infinitely-Many-Exceptional-Record-Moduli/actions/workflows/verify.yml)

[Read the argument](manuscript.md) · [Inspect the counts](counts.csv) · [Check the calculation](verify.py) · [Cain’s paper, pp. 13–14](https://arxiv.org/abs/1908.03236v2)

How often does a modulus admit more distinct magic squares of square residues than every smaller modulus? Cain’s Conjecture 9.2 proposes a particular prime family with seven exceptions. His own table includes 486, which is absent from that exception list. This draft asks whether **any finite list of exceptions** could suffice.

The argument gives a negative answer under three specified conventions. It derives exact counts for powers of three and twice powers of three, and compares their growth with the counts for the proposed prime family. The proof of infinitely many exceptional records is analytic. The finite check establishes a specific additional record at 1458.

| k | Modulus 3ᵏ | Count | Modulus 2·3ᵏ | Count |
|---:|---:|---:|---:|---:|
| 3 | 27 | 3 | 54 | 36 |
| 4 | 81 | 66 | 162 | 576 |
| 5 | 243 | 744 | 486 | 6120 |
| 6 | 729 | 7206 | 1458 | 58176 |

## Reproduce the finite checks

Download both adjacent files, or run from this directory with Python 3.9 or later. Only the standard library is used.

```sh
python3 verify.py
```

The program compares corner reconstruction with offset enumeration at each divisor center for all 1457 moduli from 2 to 1458. It also checks the CSV and tests both counting formulas. The methods share a mathematical parameterization. Reproduction does not replace independent review of the proofs.

In the CSV, B counts distinct divisor-square centers and C retains repeated centers. Both remove rotations and reflections. They upper-bound the true scaling-orbit count A. All three agree on the two families above. The earlier maximum for B and C is 32460 at 1402, which suffices for the comparison with 58176.

## Scope and questions for reviewers

This concerns modular arithmetic. It leaves open the classical question about nine distinct integer squares. Reviewers are invited to examine the counting convention in Algorithm 8.1, the stabilizer argument, and the frequency estimate. A further question is which individual powers in the doubled family actually set records.

ChatGPT/Codex assisted in developing the arguments, writing the manuscript and implementing the calculations. This is a research draft with no claim of journal acceptance or historical priority.
