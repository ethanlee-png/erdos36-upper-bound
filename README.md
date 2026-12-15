# Erdős minimum overlap constant: C ≤ 0.380854886983904862

| | |
|---|---|
| **Result** | Upper bound C ≤ 0.380854886983904862 for the Erdős minimum overlap constant (C_1b) |
| **Type** | Explicit construction (a step function), evaluated in exact integer arithmetic |
| **Verification** | Two exact checkers that share no code; a Lean 4 proof (not registered with Palomar); not refereed |
| **Author** | Ethan Nathaniel Lee |
| **Version** | 1.4.0, 15 December 2026 (UTC) |
| **Licence** | MIT (see `LICENSE` for the full credit chain) |

## Summary

Split the numbers 1, 2, …, 2n into two sets of n numbers each, shift one set against the other, and count
the pairs that line up at each shift. Erdős asked how small the largest of these counts can be made.
Divided by n, the best possible value tends to a constant C, known only to lie in a narrow interval.

This repository gives one explicit function whose largest overlap is exactly
13224609047320360284472475012784141 / 34723485241451659765797694201659392 = 0.380854886983904861…,
so C ≤ 0.380854886983904862. One command (`./check.sh`) re-checks it in a few seconds.

## 1. Statement

Let C be the Erdős minimum overlap constant, written C_1b in Terence Tao's table of optimisation constants
([constants/1b](https://teorth.github.io/optimizationproblems/constants/1b.html)). For a measurable
f : [−1,1] → [0,1] with ∫f = 1, put g = 1 − f on [−1,1], extend both by zero, and let
M(f) = sup over x of ∫ f(t) g(x+t) dt. Then C = inf over f of M(f), so any one f gives C ≤ M(f).
That this continuous constant equals Erdős's discrete limit is known (Tao's 1b page, citing J. K. Haugland,
"The minimum overlap problem revisited", arXiv:1609.08000 (2016)).

**Construction.** `construction.json` holds N = 54,784, D = 2^50 and N integers q_i with 0 ≤ q_i ≤ D and
Σ q_i = N·D/2. The function f equals q_i / D on the i-th of N equal cells of [−1,1], so ∫f = 1 exactly.

**Theorem.** For this f,

    M(f) = 2·T / (N·D²) = 13224609047320360284472475012784141
                         / 34723485241451659765797694201659392
         = 0.380854886983904861286053104387…

where T = 13224609047320360284472475012784141 is the integer overlap at the single maximising grid shift
k = −8096. Here T(k) = Σ_i q_i (D − q_{i−k}), and grid shift k is the real shift x = −2k/N, whose overlap is
2·T(k)/(N·D²). Because f is constant on each cell, the overlap is linear in x between neighbouring grid
shifts, and it is zero once |x| ≥ 2. So the largest value over all real shifts is attained at a grid shift,
and the maximum over the 109,567 grid shifts is the supremum. Hence C ≤ 0.380854886983904862 (the exact
value rounded up at the 18th decimal place).

## 2. Check the result

    git clone https://github.com/ethanlee-png/erdos36-upper-bound.git
    cd erdos36-upper-bound
    ./check.sh

This checks every file against `SHA256SUMS`, then runs two exact checkers on `construction.json`:

- `verify.py` (Python standard library only; integers and fractions, no floating point). It checks
  0 ≤ q_i ≤ D and 2·Σq_i = N·D, computes T(k) for all 109,567 shifts through one big-integer product, and
  recomputes the maximising shift directly, term by term. `--slow` recomputes every shift directly (a few minutes).
- `verify_c.c` (C with 128-bit integers; computes every shift directly). Needs a C compiler, for example
  Apple's Xcode Command Line Tools on a Mac.

Both must give the fraction above and the shift k = −8096. Expected last line:
`DONE: C <= 0.380854886983904862 re-checked.`

Control: `python3 verify.py parent/witness.json` reproduces the starting value 0.380854886983904869
(pull request #820), and `python3 verify.py parent/v1.3.0.json` reproduces version 1.3.0.

## 3. Independent checks

- [willk30](https://github.com/willk30) replayed version 1.3.0 in full on [pull request #817](https://github.com/teorth/optimizationproblems/pull/817) (14 December 2026): the exact fraction, every shift,
  and a rebuild and kernel replay of the Lean proof. Earlier, willk30 replayed version 1.2.0 on
  [pull request #754](https://github.com/teorth/optimizationproblems/pull/754) (13 December 2026).
- Version 1.4.0 has not yet been replayed by an outside party.

## 4. Comparison with other bounds

| Bound | Source | Difference from this bound |
|---|---|---|
| 0.380855628332898537 | [Sam2026j], best upper bound on Tao's table with a registered Lean proof | 7.4135 × 10⁻⁷ |
| 0.380854891578882760 | [Ivers2026b], best upper bound on Tao's table confirmed by an independent replay (no asterisk) | 4.5950 × 10⁻⁹ |
| 0.380854886990941619 | [Barisser2026], Tao's table (asterisked) | 7.0368 × 10⁻¹² |
| 0.380854886984288583 | [Lee2026b], version 1.2.0 of this repository, Tao's table (asterisked) | 3.8372 × 10⁻¹³ |
| 0.380854886984126670 | [Gu2026], Tao's table (asterisked; pull request #813, merged 14 December 2026; refines version 1.2.0) | 2.2181 × 10⁻¹³ |
| 0.380854886984108345 | Version 1.3.0 of this repository (open pull request #817) | 2.0348 × 10⁻¹³ |
| 0.380854886983904869 | Devin Wright (NIGHTFALL), open pull request #820; refines version 1.3.0; the starting point of this version | 7.7139 × 10⁻¹⁸ |

Table values are as on main of teorth/optimizationproblems on 15 December 2026 (UTC), with the open pull
requests #817 and #820. Differences are between the printed (rounded-up) bounds; between the exact values,
this bound is 7.09 × 10⁻¹⁸ below that of #820. Every witness in this table that is built on the same
54,784-cell grid was replayed exactly with `verify.py`.

The improvement is very small: about 2 parts in 10¹⁷ of the value. The construction keeps the shape and
grid of the function it starts from and moves its heights slightly. It is a refinement, not a new construction.

## 5. Method and credit

**Starting point.** `parent/witness.json` is the 54,784-cell witness of **Devin Wright (NIGHTFALL,
[d3lefts](https://github.com/d3lefts))**, submitted as Tao's-table pull request #820: file
`research/erdos-minimum-overlap/2026-12-14/best_54784.json` of
[github.com/d3lefts/d3lefts at commit `4d1273ae`](https://github.com/d3lefts/d3lefts/tree/4d1273ae170b561c7a73459dd86e2041c01b7570/research/erdos-minimum-overlap/2026-12-14),
copied unchanged (SHA-256 `ace4ba078dd8f05d57b62a6217dd932149934cc3b957da03c01988e499d2db09`). Its value is
0.380854886983904869. It refines version 1.3.0 of this repository (`parent/v1.3.0.json`) by changing heights
on the same grid, and it is distributed with the MIT notice of this lineage.

**Refinement.** 25 small steps (12 against the 100 highest shifts, then 13 against the 400 highest), the same method as version 1.3.0. Each step solves a linear program over all
54,784 heights that lowers the 100 to 400 highest shifts together, moving every height by at most 0.4 times
the gap between those shifts and the next highest one, which is small enough that no other shift can
overtake. Each step was re-scored in exact integer arithmetic and kept only if the exact maximum fell. The
heights were then rounded to multiples of 2⁻⁵⁰, with the total area repaired exactly so that ∫f = 1 holds
without error (best of 8 seeded roundings). The gains per step were of order 10⁻¹⁹, because the top shifts
of the starting point are very close together. The search is not part of the proof; the proof is the
integer computation in section 2.

**Lineage.** Version 1.3.0 refined a reflection mix of version 1.2.0 proposed by GitHub user
[kantrarian](https://github.com/kantrarian) in a comment on pull request #754 (Q_i = (L − 1)·q_i + q_{N−1−i},
L = 40,996,000,000; value 0.380854886984272171; `parent/kantrarian-reflection-v1.2.0.json`, recomputed from
`parent/v1.2.0.json`). Version 1.2.0 refined the 54,784-cell witness of Andrew Barisser ([Barisser2026]; gist
[barisser/1191bb913ef9d715a1ca25bb0e6edbf1](https://gist.github.com/barisser/1191bb913ef9d715a1ca25bb0e6edbf1)
at revision `700e541`, MIT; `parent/barisser2026-pr759.json`), which refined version 1.0.0
([10.5281/zenodo.25139347](https://doi.org/10.5281/zenodo.25139347)), which refined the 6,848-cell witness of
Lucas (Luke) Ivers ([Ivers2026b]; Zenodo [10.5281/zenodo.25130509](https://doi.org/10.5281/zenodo.25130509)
version 7, MIT; `parent/ivers2026b-v7.json`), which refines QUANTÆGIS ([Qua2026], commit `97bf27a`, MIT),
which refines Corollary Labs (release v1.1.0, commit `a23da98`, MIT).

**Versions.** 1.4.0 (this witness) replaces 1.3.0 (C ≤ 0.380854886984108345). Versions 1.0.0 to 1.3.0 remain
available on Zenodo. Versions 1.0.0 to 1.2.0 of this README gave the shift as x = 2k/N; the correct relation
is x = −2k/N. This affects only how a shift is labelled, not any value (the bound is a maximum over all
shifts). The sign was pointed out by willk30 on pull request #754.

## 6. Lean proof

`lean/` is a Lean 4.36.0 / Mathlib v4.36.0 project:

    cd lean
    lake exe cache get          # Mathlib build cache (several GB)
    lake build
    lake env lean axioms.lean   # prints the theorems and the axioms they use

It proves, in namespace `SpikeErdos36`:

- `erdos_36_upper_spike`: there is an admissible f (measurable, 0 ≤ f ≤ 1, zero outside [−1,1], ∫f = 1)
  whose overlap is at most the exact fraction above at every shift in [−2,2];
- `erdos_36_upper_spike_decimal`: the same with the strict decimal bound 0.380854886983904862;
- `C1b_le_spikeBound` and `C1b_lt_spikeBoundDecimal`: the same bounds for C1b, defined in Lean as the
  infimum over admissible f of the largest overlap.

All four use only the axioms `propext`, `Classical.choice` and `Quot.sound`; there is no `sorry` and no
`native_decide`. A clean copy was built on 15 December 2026 (UTC) with 5,436 build jobs and no errors. No
outside party has rebuilt it. It is not registered with Palomar, so on Tao's table the bound carries an
asterisk ("minimal verification") until it is independently confirmed.

The general certificate theorem and the definitions (`IsValidWitness`, `OverlapInt`) are by J. P. Samar
([jsamar/erdos36-upper-bound-lean4](https://github.com/jsamar/erdos36-upper-bound-lean4), commit `57b2c92`,
Apache-2.0), kept in `lean/Erdos36UpperBound/` with their licence and notice. The four files `Data`,
`Conv`, `Pairs` and `Main` in `lean/SpikeErdos36/` are generated from `construction.json` by
`lean/gen_lean.py`, which reproduces them byte for byte. Not formalised: that the continuous constant equals
the limit in Erdős's discrete problem (Haugland, arXiv:1609.08000).

## 7. Files

| File | Contents |
|---|---|
| `construction.json` | The witness `{"N", "D", "H"}`, with source and licence notes (SHA-256 `e08de9c21d3a70b1721afd28af604740612be775727a1c06f329a5a249af432d`) |
| `verify.py`, `verify_c.c` | The two exact checkers |
| `check.sh` | The one-command check |
| `EXPECTED` | The fraction, shift and decimal that `check.sh` expects |
| `parent/witness.json` | Devin Wright's witness from pull request #820 (commit `4d1273ae`), unchanged (the starting point) |
| `parent/v1.3.0.json` | Version 1.3.0 witness, unchanged |
| `parent/kantrarian-reflection-v1.2.0.json` | kantrarian's reflection mix of version 1.2.0, recomputed (the start of version 1.3.0) |
| `parent/v1.2.0.json` | Version 1.2.0 witness, unchanged |
| `parent/barisser2026-pr759.json` | Barisser's witness (gist revision `700e541`), unchanged |
| `parent/ivers2026b-v7.json` | Ivers's witness (Zenodo version 7), unchanged |
| `lean/` | The Lean 4 proof (section 6) |
| `SHA256SUMS` | SHA-256 of every file |
| `LICENSE`, `UPSTREAM-MIT.txt` | MIT licence with the credit chain; the retained upstream MIT notice (Corollary Labs, QUANTÆGIS) |
| `CITATION.cff`, `.zenodo.json` | Citation metadata |

## 8. Limits

- The value is exact, but it is an upper bound from one explicit function and says nothing about how far
  the true constant lies below it. The best lower bound on Tao's table, C ≥ 0.380662990878 (asterisked;
  Zenodo [10.5281/zenodo.25139112](https://doi.org/10.5281/zenodo.25139112)), is 1.9190 × 10⁻⁴ below it.
- Both checkers were written with AI assistance and have not been reviewed line by line by an outside
  person. Each is short and follows the definition directly, so the witness can be replayed with any
  independent code.
- Section 4 covers the upper bounds on Tao's table and in its open pull requests (through #820) on
  15 December 2026 (UTC), plus the reflection mix posted on #754. No claim is made beyond that comparison.

## 9. Use of AI

The search code, the runs, the checkers and this text were produced with AI assistance (Claude, Anthropic)
under the author's direction. The author ran `./check.sh` on an Apple Silicon Mac on
14 December 2026 at 6:00 PM PT; all three steps passed.

## 10. Citation

Ethan Nathaniel Lee, "An upper bound C ≤ 0.380854886983904862 for the Erdős minimum overlap constant",
Zenodo, 2026, DOI: 10.5281/zenodo.25139346 (all versions; resolves to the latest). Please also cite the work
it builds on: Devin Wright (NIGHTFALL; github.com/d3lefts/d3lefts, teorth/optimizationproblems pull request #820),
kantrarian (comment on teorth/optimizationproblems pull request #754), Barisser (gist
barisser/1191bb913ef9d715a1ca25bb0e6edbf1), Ivers (Zenodo 10.5281/zenodo.25130509), QUANTÆGIS
(github.com/quantaegis-research/erdos-minimum-overlap) and Corollary Labs
(github.com/corollarylabs/erdos-minimum-overlap-c5).
