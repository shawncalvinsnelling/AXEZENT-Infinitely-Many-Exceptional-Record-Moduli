# Infinitely many exceptional record moduli for magic squares of squares

**Shawn Calvin Snelling** · AXEZENT AI Research

Research preprint · [Version 1.0.1](https://github.com/shawncalvinsnelling/AXEZENT-Infinitely-Many-Exceptional-Record-Moduli/releases/tag/v1.0.1) · Independent review invited

[![DOI 10.5281/zenodo.25304367](https://zenodo.org/badge/DOI/10.5281/zenodo.25304367.svg)](https://doi.org/10.5281/zenodo.25304367)

[Read the PDF](manuscript.pdf) · [Read online](manuscript.md) · [View LaTeX source](manuscript.tex) · [Cite this work](CITATION.cff)

A modulus sets a **strict record** when it admits more magic squares of nine distinct square residues than every smaller modulus, using the same counting rule throughout. [Cain’s Conjecture 9.2](https://arxiv.org/pdf/1908.03236v2#page=14) predicts that, apart from seven exceptions, every record has the form 2p with p prime and p ≡ 1 (mod 4).

Cain’s table includes 486, which is missing from the exception list. **Could any finite list suffice?** This preprint argues that infinitely many records fall outside the proposed family under each of three counting conventions. The classical problem of nine distinct integer squares remains open.

## Main results

| Result | Evidence | Paper |
|---|---|---|
| Exact counts for 3ᵏ and 2·3ᵏ | Reduction to two offsets and exclusion of collisions | pp. 2–3 |
| Infinitely many exceptional records | Growth comparison using character sums and Fourier analysis | pp. 4–5 |
| A strict record at 1458 | 58,176 exceeds the upper bound of 32,460 for every smaller modulus | p. 5 |

The growth argument does not require every doubled power of three to set a record. Determining which ones do is a separate question.

## Proof audit and Lean 4

The [audit report](audit/README.md) reviews the written argument and documents the [Python checks](audit/check.py), [Lean proofs and finite checks](audit/Proof.lean), and [run log](audit/run.log). Lean checks the two finite records for the implemented B and C counts. The infinitude theorem in Lean is conditional on the counting estimates detailed in the audit.

## Reproduce the finite calculation

Keep [verify.py](verify.py) and [counts.csv](counts.csv) in the same directory. From that directory, run the following command with Python 3.9 or later. The verifier uses only the standard library.

```sh
python3 verify.py
```

The [automated checks](https://github.com/shawncalvinsnelling/AXEZENT-Infinitely-Many-Exceptional-Record-Moduli/actions/workflows/verify.yml) compare corner reconstruction with offset enumeration at each divisor center for all 1,457 moduli from 2 through 1458. Both methods use the same parameterization. The checks test the formulas on finite examples and do not establish the result for infinitely many records.

### Reading the data

All three counts identify rotations and reflections. **A** also identifies arrays related by unit-square scaling. The CSV reports **B**, which counts each distinct divisor-square center once, and **C**, which keeps repeated centers. They satisfy A ≤ B ≤ C and agree on both families below.

| k | 3ᵏ | Count | 2·3ᵏ | Count |
|---:|---:|---:|---:|---:|
| 3 | 27 | 3 | 54 | 36 |
| 4 | 81 | 66 | 162 | 576 |
| 5 | 243 | 744 | 486 | 6,120 |
| 6 | 729 | 7,206 | 1458 | 58,176 |

For smaller moduli, B and C both reach their maximum of 32,460 at 1402. That bounds every earlier A and establishes the comparison for all three counts.

## Independent review

The central interpretive question is how Cain’s scaling convention relates to Algorithm 8.1. The [review discussion](https://github.com/shawncalvinsnelling/AXEZENT-Infinitely-Many-Exceptional-Record-Moduli/issues/1) also invites checks of the stabilizers, collision counts and Fourier bound. Please identify the version and section reviewed.

## Research methods

Shawn Calvin Snelling led the research using AXEZENT’s AI tools, algorithms and research frameworks. AI assistance included mathematical derivations, manuscript preparation and computational verification.

## Cite this preprint

Snelling, S. C. (2026). *Infinitely Many Exceptional Record Moduli for Magic Squares of Squares* (Version 1.0.1) [Preprint]. Zenodo. https://doi.org/10.5281/zenodo.25304367

Use the DOI above for this version. The [all-versions DOI](https://doi.org/10.5281/zenodo.25304366) resolves to the latest version. [Author ORCID](https://orcid.org/0009-0009-3605-7109)

## Companion paper

[A Classification of Parker Residue Rings](https://doi.org/10.5281/zenodo.25323039) presents a computer-assisted classification addressing Cain’s Conjectures 9.3 and 9.4 on the largest odd and overall Parker moduli. [Verification code and data](https://github.com/shawncalvinsnelling/AXEZENT-Complete-Classification-of-Parker-Residue-Rings)
