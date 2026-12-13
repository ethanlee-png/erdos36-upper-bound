# An upper bound for the Erdős minimum overlap constant: C ≤ 0.380854886984288583

**Status:** explicit construction, checked in exact integer arithmetic by two checkers that share no code.
A Lean 4 proof is included (section 5); it is not registered with Palomar. Not refereed. Prepared with AI assistance; see section 8.

Author: Ethan Nathaniel Lee (who answers for this result). Date found: 12 December 2026.

**In brief.** Split the numbers 1, 2, …, 2n into two sets of n numbers each. Shift one set against the
other; at each shift, count the pairs that line up. Erdős asked how small the largest of these counts can be
made. Divided by n, the answer tends to a constant C, which is known only to lie in a narrow interval.
This note proves the upper bound C ≤ 0.380854886984288583 by giving one explicit example (a "witness") and computing its
largest overlap exactly. The example refines a public example by Andrew Barisser, which in turn refined version 1.0.0 of this deposit, and it lowers his bound by 6.6530 × 10⁻¹². Anyone can re-check the result with one command (section 4), which runs two exact
checkers that share no code. A Lean 4 proof is also included (section 5).

## 1. Statement

Let C be the Erdős minimum overlap constant, written C_1b in Terence Tao's table of optimisation constants
([constants/1b](https://teorth.github.io/optimizationproblems/constants/1b.html)). For a measurable
f : [−1,1] → [0,1] with ∫f = 1, put g = 1 − f on [−1,1], extend both by zero, and let
M(f) = sup over x of ∫ f(t) g(x+t) dt. Then C = inf over f of M(f), so any one f gives C ≤ M(f).
That this continuous constant equals Erdős's discrete limit is known (Tao's 1b page, citing J. K. Haugland,
"The minimum overlap problem revisited", arXiv:1609.08000 (2016)).

**Construction.** `construction.json` holds N = 54,784 and D = 2^50 and N integers q_i with 0 ≤ q_i ≤ D and
Σ q_i = N·D/2. The function f equals q_i / D on the i-th of N equal cells of [−1,1], so ∫f = 1 exactly.

**Theorem.** For this f,

    M(f) = 2·T / (N·D²) = 1653076130916710554056784023070321
                         / 4340435655181457470724711775207424
         = 0.380854886984288582790076879009…

where T = 13224609047333684432454272184562568 is the integer overlap at the single maximising grid shift k = +10454
(convention T(k) = Σ_i q_i (D − q_{i−k}), where the shift x = k·2/N gives overlap 2·T(k)/(N·D²)). Because f
is constant on each cell, the overlap is linear in x between neighbouring grid shifts, and it is zero once
|x| ≥ 2. So its largest value over all real shifts is attained at a grid shift, and the maximum over the
109,567 grid shifts is the supremum. Hence C ≤ 0.380854886984288583 (the exact value, rounded up at the 18th
decimal place).

## 2. How big this is, honestly

| Bound | Source | This result is lower by |
|---|---|---|
| 0.380855628332898537 | [Sam2026j], best upper bound with a registered Lean proof on Tao's table | 7.4135 × 10⁻⁷ |
| 0.380854896843841683 | [Son2026d], best asterisked upper bound merged on Tao's table (main 201e014) | 9.8596 × 10⁻⁹ |
| 0.380854891578882760 | [Ivers2026b], open pull request #744, the start of version 1.0.0 of this deposit | 4.5946 × 10⁻⁹ |
| 0.380854886990941619 | [Barisser2026], open pull request #759 (refines version 1.0.0 of this deposit), the parent of this witness | 6.6530 × 10⁻¹² |
| 0.380854889671335288 | version 1.1.0 of this deposit (superseded) | 2.6870 × 10⁻⁹ |
| 0.380854890063592361 | version 1.0.0 of this deposit (superseded) | 3.0793 × 10⁻⁹ |

Rows marked as open pull requests are submissions to the table that were not yet merged when this was written. In absolute terms every difference here is tiny, and the last step is the smallest: the example keeps the shape and the grid of the example it starts from and moves its heights slightly. It is a refinement, not a new construction or a new idea.

## 3. Method and credit

The starting point is the 54,784-cell witness of **Andrew Barisser**, submitted to Tao's table as [Barisser2026] (open pull request #759 at the time of writing) and published as `construction.json` in the GitHub gist [barisser/1191bb913ef9d715a1ca25bb0e6edbf1](https://gist.github.com/barisser/1191bb913ef9d715a1ca25bb0e6edbf1) (revision `700e541`; SHA-256 `84a7654ccbeb371ad8b119f3459c24a768b658d878316bc724c78b6667c61e55`). That file carries the MIT licence text of the work it derives from, and the pull request invites consolidation with full attribution. His witness refines version 1.0.0 of this deposit ([10.5281/zenodo.25139347](https://doi.org/10.5281/zenodo.25139347)), which refined the 6,848-cell witness of **Lucas (Luke) Ivers** ([Ivers2026b], open pull request #744; Zenodo [10.5281/zenodo.25130509](https://doi.org/10.5281/zenodo.25130509) version 7, MIT; SHA-256 of `witness.json` `a266e8a79d8a46e73360fc0cb8c5f239db3451f04dd73bf5c54d3aa6e8d8ed5d`), which refines the QUANTÆGIS construction ([Qua2026], commit `97bf27a`, MIT), which refines the Corollary Labs witness (release v1.1.0, commit `a23da98`, MIT). Unchanged copies of the two witnesses this chain passes through are in `parent/`, so the lineage can be checked.

What is new here: one step of a predictor-corrector sequential linear program over all shifts (floating point, 32 cores, about 23 minutes on rented cloud machines) on the parent's own 54,784-cell grid, then rounding of every height to a multiple of 2⁻⁵⁰, with the total area repaired exactly so that ∫f = 1 holds without error. The search code is not needed to check the result and is not included. Version 1.2.0 of this deposit replaces the witness of version 1.1.0 (C ≤ 0.380854889671335288) with this one; versions 1.0.0 and 1.1.0 stay available on Zenodo.

The optimisation is not part of the proof. The proof is the integer computation in section 4.

## 4. Check it yourself (a few seconds)

    ./check.sh

It checks every file's SHA-256, then runs two exact checkers on `construction.json`:

- `verify.py` (Python standard library only, integers and fractions, no floating point): checks
  0 ≤ q_i ≤ D and 2·Σq_i = N·D, computes T(k) for all 109,567 shifts through one big-integer product, and
  recomputes the maximising shift directly, term by term. Add `--slow` to recompute every shift directly
  (a few minutes).
- `verify_c.c` (C with 128-bit integers, which computes every shift directly; needs a C compiler, such as
  the one in Apple's Xcode Command Line Tools on a Mac).

Both must give the fraction above and the shift k = +10454. Expected last line: `DONE: C <= 0.380854886984288583 re-checked.`
As a control, `python3 verify.py parent/witness.json` reproduces the parent's published value
0.380854886990941619.

## 5. Lean proof

`lean/` is a Lean 4.36.0 / Mathlib v4.36.0 project:

    cd lean
    lake exe cache get          # Mathlib build cache (several GB)
    lake build
    lake env lean axioms.lean   # prints the theorems and the axioms they use

It proves, in namespace `SpikeErdos36`:

- `erdos_36_upper_spike`: there is an admissible f (measurable, 0 ≤ f ≤ 1, zero outside [−1,1], ∫f = 1)
  whose overlap is at most the exact fraction above at every shift in [−2,2];
- `erdos_36_upper_spike_decimal`: the same with the strict decimal bound 0.380854886984288583;
- `C1b_le_spikeBound` and `C1b_lt_spikeBoundDecimal`: the same bounds for C1b, defined in Lean as the
  infimum over admissible f of the largest overlap.

All four use only the axioms `propext`, `Classical.choice` and `Quot.sound`; there is no `sorry` and no
`native_decide`. The project was built on 13 December 2026 (UTC) in the author's research system (5,436 build jobs, no errors);
no outside party has re-built it yet. It is not registered with the Palomar registry, so on Tao's table the
bound keeps its asterisk ("minimal verification") until a second party confirms it.

The general certificate theorem and the definitions (`IsValidWitness`, `OverlapInt`) are by J. P. Samar
([jsamar/erdos36-upper-bound-lean4](https://github.com/jsamar/erdos36-upper-bound-lean4), commit `57b2c92`,
Apache-2.0), kept in `lean/Erdos36UpperBound/` with their licence and notice. The four files `Data`, `Conv`,
`Pairs` and `Main` in `lean/SpikeErdos36/` are generated from `construction.json` by `lean/gen_lean.py`;
re-running it reproduces them byte for byte. Not formalised: that the continuous constant equals the limit
in Erdős's discrete problem (Haugland, arXiv:1609.08000).

## 6. Files

| File | What it is |
|---|---|
| `construction.json` | The witness: `{"N", "D", "H"}` (SHA-256 `a950307fba2f072b62f90568611cd0b149a9f82ec5639388fc9f3b9e41979315`) |
| `verify.py`, `verify_c.c` | The two exact checkers |
| `check.sh` | The one-command check |
| `parent/witness.json` | Barisser's witness from pull request #759, unchanged (the starting point) |
| `parent/ivers2026b-v7.json` | Ivers2026b's witness, unchanged (the start of version 1.0.0) |
| `SHA256SUMS` | SHA-256 of every file |
| `LICENSE`, `UPSTREAM-MIT.txt` | MIT (with the credit chain); the upstream MIT notice (Corollary Labs, QUANTÆGIS), retained |
| `lean/` | The Lean 4 proof (section 5) |
| `CITATION.cff`, `.zenodo.json` | How to cite this deposit and the work it builds on |

## 7. Limits

- The value is exact, but it is an upper bound from one explicit function: it says nothing about how far
  the true constant lies below it. The best lower bound we know of, C ≥ 0.380662990878 (by the same author,
  Zenodo [10.5281/zenodo.25139112](https://doi.org/10.5281/zenodo.25139112), submitted to Tao's table), is
  1.9190 × 10⁻⁴ below it.
- Both checkers were written with the same AI assistance and have not been reviewed by an outside person.
  Each is short and reads the definition directly; anyone can replay the witness with their own code.
- The improvement is very small (6.6530 × 10⁻¹² below the parent, about 1.7469 × 10⁻¹¹ of the value) and comes from refining a public example.
- Section 2 compares with every upper bound we found on Tao's table, in its open pull requests and in a
  search of other public sources on 12 December 2026. We claim nothing beyond that comparison.

## 8. Use of AI

The optimisation code, the runs, the checkers and this text were produced with AI assistance (Claude,
Anthropic), working inside the author's research system, under the author's direction.

Author's review: the author read this text and ran `./check.sh` on the author's own computer (Apple Silicon Mac) on 12 December 2026 at 9:01 PM PT: all three steps passed, ending `DONE: C <= 0.380854886984288583 re-checked.`

## 9. How to cite

Ethan Nathaniel Lee, "An upper bound C ≤ 0.380854886984288583 for the Erdős minimum overlap constant", Zenodo,
2026, DOI: 10.5281/zenodo.25139346 (all versions; it resolves to the latest). Please also cite the witnesses it refines: Barisser (gist barisser/1191bb913ef9d715a1ca25bb0e6edbf1, pull request #759), Ivers (Zenodo 10.5281/zenodo.25130509),
QUANTÆGIS (github.com/quantaegis-research/erdos-minimum-overlap) and Corollary Labs
(github.com/corollarylabs/erdos-minimum-overlap-c5).
