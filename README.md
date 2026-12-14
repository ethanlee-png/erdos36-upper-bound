# Erdős minimum overlap constant: C ≤ 0.380854886984108345

| | |
|---|---|
| **Result** | Upper bound C ≤ 0.380854886984108345 for the Erdős minimum overlap constant (C_1b) |
| **Type** | Explicit construction (a step function), evaluated in exact integer arithmetic |
| **Verification** | Two exact checkers that share no code; a Lean 4 proof (not registered with Palomar); not refereed |
| **Author** | Ethan Nathaniel Lee |
| **Version** | 1.3.0, 14 December 2026 |
| **Licence** | MIT (see `LICENSE` for the full credit chain) |

## Summary

Split the numbers 1, 2, …, 2n into two sets of n numbers each, shift one set against the other, and count
the pairs that line up at each shift. Erdős asked how small the largest of these counts can be made.
Divided by n, the best possible value tends to a constant C, known only to lie in a narrow interval.

This repository gives one explicit function whose largest overlap is exactly
6612304523663712963957364389854143 / 17361742620725829882898847100829696 = 0.380854886984108344…,
so C ≤ 0.380854886984108345. One command (`./check.sh`) re-checks it in a few seconds.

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

    M(f) = 2·T / (N·D²) = 6612304523663712963957364389854143
                         / 17361742620725829882898847100829696
         = 0.380854886984108344415500578555…

where T = 13224609047327425927914728779708286 is the integer overlap at the single maximising grid shift
k = −10945. Here T(k) = Σ_i q_i (D − q_{i−k}), and grid shift k is the real shift x = −2k/N, whose overlap is
2·T(k)/(N·D²). Because f is constant on each cell, the overlap is linear in x between neighbouring grid
shifts, and it is zero once |x| ≥ 2. So the largest value over all real shifts is attained at a grid shift,
and the maximum over the 109,567 grid shifts is the supremum. Hence C ≤ 0.380854886984108345 (the exact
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

Both must give the fraction above and the shift k = −10945. Expected last line:
`DONE: C <= 0.380854886984108345 re-checked.`

Control: `python3 verify.py parent/witness.json` reproduces the starting value 0.380854886984272171 (its
scale D′ is too large for `verify_c.c`).

## 3. Independent checks

- [willk30](https://github.com/willk30) replayed version 1.2.0 in full on [pull request #754](https://github.com/teorth/optimizationproblems/pull/754) (13 December 2026): both checkers, a separate
  exact convolution of their own and a rebuild of the Lean proof. Version 1.3.0 has not yet been replayed by
  an outside party.
- willk30 also replayed kantrarian's starting value independently (pull request #754, 14 December 2026).

## 4. Comparison with other bounds

| Bound | Source | Difference from this bound |
|---|---|---|
| 0.380855628332898537 | [Sam2026j], best upper bound on Tao's table with a registered Lean proof | 7.4135 × 10⁻⁷ |
| 0.380854891578882760 | [Ivers2026b], best upper bound on Tao's table confirmed by an independent replay (no asterisk) | 4.5948 × 10⁻⁹ |
| 0.380854886990941619 | [Barisser2026], Tao's table (asterisked) | 6.8333 × 10⁻¹² |
| 0.380854886984288583 | [Lee2026b], version 1.2.0 of this repository, Tao's table (asterisked) | 1.8024 × 10⁻¹³ |
| 0.380854886984272171 | Reflection mix of version 1.2.0 by kantrarian (comment on pull request #754; not a table row); the starting point of this version | 1.6383 × 10⁻¹³ |
| 0.380854886984126670 | [Gu2026], Tao's table (asterisked; pull request #813, merged 14 December 2026; refines version 1.2.0) | 1.8325 × 10⁻¹⁴ |

Table values are as on main of teorth/optimizationproblems at commit `99462d9d` (14 December 2026). Every
witness in this table that is built on the same 54,784-cell grid was replayed exactly with `verify.py`.

The improvement is very small: 1.8325 × 10⁻¹⁴ below the next-best published bound, about 5 parts in 10¹⁴ of the value. The construction keeps the shape and
grid of the function it starts from and moves its heights slightly. It is a refinement, not a new construction.

## 5. Method and credit

**Starting point.** `parent/witness.json` is a variant of version 1.2.0 proposed by GitHub user
**[kantrarian](https://github.com/kantrarian)** in a comment on Tao's-table pull request #754: the version 1.2.0 heights mixed with their
mirror image, Q_i = (L − 1)·q_i + q_{N−1−i}, with L = 40,996,000,000 and scale D′ = L·D. Its value is
0.380854886984272171. The file is recomputed from that recipe and the unchanged version 1.2.0 witness
(`parent/v1.2.0.json`).

**Refinement.** 18 small steps. Each step solves a linear program over all 54,784 heights that lowers the
60 to 150 highest shifts together, moving every height by at most 0.4 times the gap between those shifts and
the next highest one, which is small enough that no other shift can overtake. Each step was re-scored in
exact integer arithmetic and kept only if the exact maximum fell. The heights were then rounded to
multiples of 2⁻⁵⁰, with the total area repaired exactly so that ∫f = 1 holds without error. Larger steps
gave nothing: in the starting point, 37,177 of the 109,567 shifts lie within 10⁻¹² of the maximum. The
search is not part of the proof; the proof is the integer computation in section 2.

**Lineage.** Version 1.2.0 refined the 54,784-cell witness of Andrew Barisser ([Barisser2026]; gist
[barisser/1191bb913ef9d715a1ca25bb0e6edbf1](https://gist.github.com/barisser/1191bb913ef9d715a1ca25bb0e6edbf1)
at revision `700e541`, MIT; `parent/barisser2026-pr759.json`), which refined version 1.0.0
([10.5281/zenodo.25139347](https://doi.org/10.5281/zenodo.25139347)), which refined the 6,848-cell witness of
Lucas (Luke) Ivers ([Ivers2026b]; Zenodo [10.5281/zenodo.25130509](https://doi.org/10.5281/zenodo.25130509)
version 7, MIT; `parent/ivers2026b-v7.json`), which refines QUANTÆGIS ([Qua2026], commit `97bf27a`, MIT),
which refines Corollary Labs (release v1.1.0, commit `a23da98`, MIT).

**Versions.** 1.3.0 (this witness) replaces 1.2.0 (C ≤ 0.380854886984288583). Versions 1.0.0 to 1.2.0 remain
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
- `erdos_36_upper_spike_decimal`: the same with the strict decimal bound 0.380854886984108345;
- `C1b_le_spikeBound` and `C1b_lt_spikeBoundDecimal`: the same bounds for C1b, defined in Lean as the
  infimum over admissible f of the largest overlap.

All four use only the axioms `propext`, `Classical.choice` and `Quot.sound`; there is no `sorry` and no
`native_decide`. A clean copy was built on 14 December 2026 (UTC) with 5,436 build jobs and no errors. No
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
| `construction.json` | The witness `{"N", "D", "H"}`, with source and licence notes (SHA-256 `07de0775d6bcfb9c5fa12bd518dfd92abbc60ced99746d23f7b9350b95a57bb4`) |
| `verify.py`, `verify_c.c` | The two exact checkers |
| `check.sh` | The one-command check |
| `EXPECTED` | The fraction, shift and decimal that `check.sh` expects |
| `parent/witness.json` | kantrarian's reflection mix of version 1.2.0, recomputed (the starting point) |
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
- Section 4 covers the upper bounds on Tao's table and in its open pull requests (through #814) on
  14 December 2026, plus the reflection mix posted on #754. No claim is made beyond that comparison.

## 9. Use of AI

The search code, the runs, the checkers and this text were produced with AI assistance (Claude, Anthropic)
under the author's direction. The author read this text and ran `./check.sh` on an Apple Silicon Mac on
14 December 2026 at 9:21 AM PT; all three steps passed.

## 10. Citation

Ethan Nathaniel Lee, "An upper bound C ≤ 0.380854886984108345 for the Erdős minimum overlap constant",
Zenodo, 2026, DOI: 10.5281/zenodo.25139346 (all versions; resolves to the latest). Please also cite the work
it builds on: kantrarian (comment on teorth/optimizationproblems pull request #754), Barisser (gist
barisser/1191bb913ef9d715a1ca25bb0e6edbf1), Ivers (Zenodo 10.5281/zenodo.25130509), QUANTÆGIS
(github.com/quantaegis-research/erdos-minimum-overlap) and Corollary Labs
(github.com/corollarylabs/erdos-minimum-overlap-c5).
