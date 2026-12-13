# An upper bound for the Erdős minimum overlap constant: C ≤ 0.380854890063592361

**Status:** explicit construction, checked in exact integer arithmetic by two checkers that share no code.
A Lean 4 proof is included (section 5); it is not registered with Palomar. Not refereed. Prepared with AI assistance; see section 8.

Author: Ethan Nathaniel Lee (who answers for this result). Date found: 12 December 2026.

## 1. Statement

Let C be the Erdős minimum overlap constant, written C_1b in Terence Tao's table of optimisation constants
([constants/1b](https://teorth.github.io/optimizationproblems/constants/1b.html)). For a measurable
f : [−1,1] → [0,1] with ∫f = 1, put g = 1 − f on [−1,1], extend both by zero, and let
M(f) = sup over x of ∫ f(t) g(x+t) dt. Then C = inf over f of M(f), so any one f gives C ≤ M(f).

**Construction.** `construction.json` holds N = 13,696 and D = 2^50 and N integers q_i with 0 ≤ q_i ≤ D and
Σ q_i = N·D/2. The function f equals q_i / D on the i-th of N equal cells of [−1,1], so ∫f = 1 exactly.

**Theorem.** For this f,

    M(f) = 2·T / (N·D²) = 3306152288564460928516830687642179
                         / 8680871310362914941449423550414848
         = 0.380854890063592360567855880698…

where T = 3306152288564460928516830687642179 is the integer overlap at the single maximising grid shift k = +601
(convention T(k) = Σ_i q_i (D − q_{i−k})). Between neighbouring grid shifts the overlap is affine and beyond
|k| = N it is zero, so this grid maximum is the supremum over all real shifts. Hence C ≤ 0.380854890063592361
(rounded up).

## 2. How big this is, honestly

| Bound | Source | This result is lower by |
|---|---|---|
| 0.380855628332898537 | [Sam2026j], best upper bound with a registered Lean proof on Tao's table | 7.3827e-07 |
| 0.380854896843841683 | [Son2026d], best asterisked upper bound merged on Tao's table (main 201e014) | 6.7802e-09 |
| 0.380854891578882760 | [Ivers2026b], open pull request #744, the parent of this witness | 1.5153e-09 |

This is the same shape as the witnesses it starts from, on a finer grid. It is a refinement, not a new
construction or a new idea.

## 3. Method and credit

The starting point is the 6,848-cell witness of **Lucas (Luke) Ivers**, submitted to Tao's table as [Ivers2026b]
(open pull request #744 at the time of writing), deposited as `witness.json` in Zenodo record
[10.5281/zenodo.25130509](https://doi.org/10.5281/zenodo.25130509) (version 7, MIT licence as stated on the
record; SHA-256 of `witness.json` `a266e8a79d8a46e73360fc0cb8c5f239db3451f04dd73bf5c54d3aa6e8d8ed5d`).
That witness refines the QUANTÆGIS construction ([Qua2026], commit `97bf27a`, MIT), which refines the
Corollary Labs witness (release v1.1.0, commit `a23da98`, MIT). A copy of the parent is in `parent/` so the
lineage can be checked.

What is new here: every cell of the parent was split in two (13,696 cells), the heights were nudged by 1e-5 and re-optimised for 30 minutes in floating point with a predictor-corrector sequential linear program over all shifts, then rounded to multiples of 2^-50 with the integral repaired exactly. The same shape on a grid twice as fine, not a new construction. The search code is not needed for checking.

The optimisation is not part of the proof. The proof is the integer computation in section 4.

## 4. Check it yourself (about a second)

    ./check.sh

It checks every file's SHA-256, then runs two exact checkers on `construction.json`:

- `verify.py` (Python standard library only, integers and fractions, no floating point): checks
  0 ≤ q_i ≤ D and 2·Σq_i = N·D, computes T(k) for all 27,391 shifts through one big-integer product, and
  re-sums the deciding shift term by term. Add `--slow` to re-sum every shift (a few minutes).
- `verify_c.c` (C with 128-bit integers, a direct scan over all shifts; needs a C compiler).

Both must give the fraction above and the shift k = +601. Expected last line: `DONE: C <= 0.380854890063592361 re-checked.`
`python3 verify.py parent/witness.json` reproduces the parent's published value.

## 5. Lean proof

`lean/` is a Lean 4.36.0 / Mathlib v4.36.0 project:

    cd lean
    lake exe cache get          # Mathlib build cache (several GB)
    lake build
    lake env lean axioms.lean   # prints the theorems and the axioms they use

It proves, in namespace `SpikeErdos36`:

- `erdos_36_upper_spike`: there is an admissible f (measurable, 0 ≤ f ≤ 1, zero outside [−1,1], ∫f = 1)
  whose overlap is at most the exact fraction above at every shift in [−2,2];
- `erdos_36_upper_spike_decimal`: the same with the strict decimal bound 0.380854890063592361;
- `C1b_le_spikeBound` and `C1b_lt_spikeBoundDecimal`: the same bounds for C1b, defined in Lean as the
  infimum over admissible f of the largest overlap.

All four use only the axioms `propext`, `Classical.choice` and `Quot.sound`; there is no `sorry` and no
`native_decide`. Built on 13 December 2026 (UTC) in the author's research system (5,436 jobs). Not
registered with Palomar, so on Tao's table it still counts as unverified until a second party confirms it.

The general certificate theorem and the definitions (`IsValidWitness`, `OverlapInt`) are by J. P. Samar
([jsamar/erdos36-upper-bound-lean4](https://github.com/jsamar/erdos36-upper-bound-lean4), commit `57b2c92`,
Apache-2.0), kept in `lean/Erdos36UpperBound/` with their licence and notice. The four files `Data`, `Conv`,
`Pairs` and `Main` in `lean/SpikeErdos36/` are generated from `construction.json` by `lean/gen_lean.py`;
re-running it reproduces them byte for byte. Not formalised: that the continuous constant equals the limit
in Erdős's discrete problem (Haugland, arXiv:1609.08000).

## 6. Files

| File | What it is |
|---|---|
| `construction.json` | The witness: `{"N", "D", "H"}` (SHA-256 `dd7e13a5bec635802ff219ebf534347f502c949a737f7b25aaf80ee4b816cbd8`) |
| `verify.py`, `verify_c.c` | The two exact checkers |
| `check.sh` | The one-command check |
| `parent/witness.json` | Ivers2026b's witness, unchanged (the starting point) |
| `SHA256SUMS` | SHA-256 of every file |
| `LICENSE`, `UPSTREAM-MIT.txt` | MIT; the upstream MIT notice (Corollary Labs, QUANTÆGIS), retained |
| `lean/` | The Lean 4 proof (section 5) |
| `CITATION.cff`, `.zenodo.json` | How to cite this deposit and the work it builds on |

## 7. Limits

- The value is exact, but it is an upper bound from one explicit function: it says nothing about how far
  the true constant lies below it. The best lower bounds known are about 2e-4 below it.
- Both checkers were written with the same AI assistance and have not been reviewed by an outside person.
  Each is short and reads the definition directly; anyone can replay the witness with their own code.
- The improvement is small and comes from refining a public witness.
- No claim of priority beyond what is listed in section 2, checked on 12 December 2026.

## 8. Use of AI

The optimisation code, the runs, the checkers and this text were produced with AI assistance (Claude,
Anthropic), working inside the author's research system, under the author's direction.

Author's review: pending. This line will be replaced, before the release, by the date on which the author
read this text and personally ran `./check.sh`.

## 9. How to cite

Ethan Nathaniel Lee, "An upper bound C ≤ 0.380854890063592361 for the Erdős minimum overlap constant", Zenodo,
2026, DOI: TO BE ASSIGNED. Please also cite the witnesses it refines: Ivers (Zenodo 10.5281/zenodo.25130509),
QUANTÆGIS (github.com/quantaegis-research/erdos-minimum-overlap) and Corollary Labs
(github.com/corollarylabs/erdos-minimum-overlap-c5).
