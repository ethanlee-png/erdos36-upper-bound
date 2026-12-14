# An upper bound for the Erdős minimum overlap constant: C ≤ 0.380854886984108345

**Status:** explicit construction, checked in exact integer arithmetic by two checkers that share no code.
A Lean 4 proof is included (section 5); it is not registered with Palomar. Not refereed. Prepared with AI assistance; see section 8.

Author: Ethan Nathaniel Lee (who answers for this result). Date found: 14 December 2026 (version 1.3.0; earlier versions 12 December 2026).

**In brief.** Split the numbers 1, 2, …, 2n into two sets of n numbers each. Shift one set against the
other; at each shift, count the pairs that line up. Erdős asked how small the largest of these counts can be
made. Divided by n, the answer tends to a constant C, which is known only to lie in a narrow interval.
This note proves the upper bound C ≤ 0.380854886984108345 by giving one explicit example (a "witness") and computing its
largest overlap exactly. The example refines a variant of version 1.2.0 of this deposit proposed by GitHub user kantrarian, and it lowers that bound by 1.6383 × 10⁻¹³. Anyone can re-check the result with one command (section 4), which runs two exact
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

    M(f) = 2·T / (N·D²) = 6612304523663712963957364389854143
                         / 17361742620725829882898847100829696
         = 0.380854886984108344415500578555…

where T = 13224609047327425927914728779708286 is the integer overlap at the single maximising grid shift k = −10945
(convention T(k) = Σ_i q_i (D − q_{i−k}); the grid shift k is the real shift x = −2k/N, which has overlap 2·T(k)/(N·D²).
Versions 1.0.0 to 1.2.0 printed x = 2k/N here. That was a sign slip in the text only: it changes which x a grid shift is called, not M(f), which is the maximum over all shifts, so no value changes. Thanks to willk30 for spotting it). Because f
is constant on each cell, the overlap is linear in x between neighbouring grid shifts, and it is zero once
|x| ≥ 2. So its largest value over all real shifts is attained at a grid shift, and the maximum over the
109,567 grid shifts is the supremum. Hence C ≤ 0.380854886984108345 (the exact value, rounded up at the 18th
decimal place).

## 2. How big this is, honestly

| Bound | Source | This result is lower by |
|---|---|---|
| 0.380855628332898537 | [Sam2026j], best upper bound with a registered Lean proof on Tao's table | 7.4135 × 10⁻⁷ |
| 0.380854891578882760 | [Ivers2026b], best upper bound on Tao's table confirmed by an independent replay (no asterisk) | 4.5948 × 10⁻⁹ |
| 0.380854886990941619 | [Barisser2026], on Tao's table (asterisked) | 6.8333 × 10⁻¹² |
| 0.380854886984288583 | [Lee2026b], version 1.2.0 of this deposit, on Tao's table (asterisked; superseded) | 1.8024 × 10⁻¹³ |
| 0.380854886984126670 | [Gu2026] by Alex Gu, on Tao's table (asterisked; pull request #813, merged 14 December 2026; refines version 1.2.0 of this deposit) | 1.8325 × 10⁻¹⁴ |
| 0.380854886984272171 | reflection mix of version 1.2.0 by kantrarian (comment on pull request #754; not a table row), the parent of this witness | 1.6383 × 10⁻¹³ |
| 0.380854889671335288 | version 1.1.0 of this deposit (superseded) | 2.6872 × 10⁻⁹ |
| 0.380854890063592361 | version 1.0.0 of this deposit (superseded) | 3.0795 × 10⁻⁹ |

Table rows as on main of teorth/optimizationproblems at commit `99462d9d` (14 December 2026); we replayed the [Gu2026] witness exactly with `verify.py`. In absolute terms every difference here is tiny, and the last step is the smallest: the example keeps the shape and the grid of the example it starts from and moves its heights slightly. It is a refinement, not a new construction or a new idea.

## 3. Method and credit

The starting point (`parent/witness.json`) is a variant of version 1.2.0 of this deposit proposed by **GitHub user kantrarian** in a comment on Tao's-table pull request #754: mix the version 1.2.0 heights with their mirror image, Q_i = (L − 1)·q_i + q_{N−1−i} with L = 40,996,000,000 and new scale D′ = L·D. This gives 0.380854886984272171, 1.6412 × 10⁻¹³ below version 1.2.0; we replayed it exactly (`python3 verify.py parent/witness.json`). The file here is recomputed from that recipe and the unchanged version 1.2.0 witness (`parent/v1.2.0.json`).

Version 1.2.0 refined the 54,784-cell witness of **Andrew Barisser** ([Barisser2026], gist [barisser/1191bb913ef9d715a1ca25bb0e6edbf1](https://gist.github.com/barisser/1191bb913ef9d715a1ca25bb0e6edbf1) at revision `700e541`, MIT; kept unchanged as `parent/barisser2026-pr759.json`), which refined version 1.0.0 of this deposit ([10.5281/zenodo.25139347](https://doi.org/10.5281/zenodo.25139347)), which refined the 6,848-cell witness of **Lucas (Luke) Ivers** ([Ivers2026b]; Zenodo [10.5281/zenodo.25130509](https://doi.org/10.5281/zenodo.25130509) version 7, MIT; kept unchanged as `parent/ivers2026b-v7.json`), which refines the QUANTÆGIS construction ([Qua2026], commit `97bf27a`, MIT), which refines the Corollary Labs witness (release v1.1.0, commit `a23da98`, MIT).

What is new here: 18 small exact steps. Each step solves a linear program over all 54,784 heights that lowers the 60 to 150 highest shifts together, with every height moved by at most 0.4 times the gap between those shifts and the next highest one, small enough that no other shift can overtake; each step was then re-scored in exact integer arithmetic and kept only if the exact maximum went down. The heights were finally rounded to multiples of 2⁻⁵⁰ with the total area repaired exactly, so that ∫f = 1 holds without error. The steps took under an hour on one 4-core cloud machine. Larger steps gave nothing: in the parent, 37,177 of the 109,567 shifts sit within 10⁻¹² of the maximum. Version 1.3.0 of this deposit replaces the witness of version 1.2.0 (C ≤ 0.380854886984288583); versions 1.0.0 to 1.2.0 stay available on Zenodo.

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

Both must give the fraction above and the shift k = −10945. Expected last line: `DONE: C <= 0.380854886984108345 re-checked.`
As a control, `python3 verify.py parent/witness.json` reproduces the parent's value 0.380854886984272171
(its scale D′ is too large for `verify_c.c`, which is why only `verify.py` is used for it).

## 5. Lean proof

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
`native_decide`. The project was built on 14 December 2026 (UTC) in the author's research system (5,436 build jobs, no errors);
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
| `construction.json` | The witness: `{"N", "D", "H"}` plus its source and licence notes (SHA-256 `07de0775d6bcfb9c5fa12bd518dfd92abbc60ced99746d23f7b9350b95a57bb4`) |
| `verify.py`, `verify_c.c` | The two exact checkers |
| `check.sh` | The one-command check |
| `parent/witness.json` | kantrarian's reflection mix of version 1.2.0, recomputed (the starting point) |
| `parent/v1.2.0.json` | Version 1.2.0 of this deposit, unchanged |
| `parent/barisser2026-pr759.json` | Barisser's witness (gist revision `700e541`), unchanged (the start of version 1.2.0) |
| `parent/ivers2026b-v7.json` | Ivers2026b's witness, unchanged (the start of version 1.0.0) |
| `SHA256SUMS` | SHA-256 of every file |
| `LICENSE`, `UPSTREAM-MIT.txt` | MIT (with the credit chain); the upstream MIT notice (Corollary Labs, QUANTÆGIS), retained |
| `lean/` | The Lean 4 proof (section 5) |
| `CITATION.cff`, `.zenodo.json` | How to cite this deposit and the work it builds on |

## 7. Limits

- The value is exact, but it is an upper bound from one explicit function: it says nothing about how far
  the true constant lies below it. The best lower bound we know of, C ≥ 0.380662990878 (by the same author,
  Zenodo [10.5281/zenodo.25139112](https://doi.org/10.5281/zenodo.25139112), on Tao's table, asterisked), is
  1.9190 × 10⁻⁴ below it.
- Both checkers were written with the same AI assistance and have not been reviewed by an outside person.
  Each is short and reads the definition directly; anyone can replay the witness with their own code.
- The improvement is very small (1.6383 × 10⁻¹³ below the parent, about 4.3 × 10⁻¹³ of the value) and comes from refining a public example.
- Section 2 compares with every upper bound we found on Tao's table, and in its open pull requests (through #814) on
  14 December 2026, plus the reflection mix posted in a comment on #754. We claim nothing beyond that comparison.

## 8. Use of AI

The optimisation code, the runs, the checkers and this text were produced with AI assistance (Claude,
Anthropic), working inside the author's research system, under the author's direction.

Author's review: pending (the author reads this text and runs `./check.sh` on the author's own computer before the release).

## 9. How to cite

Ethan Nathaniel Lee, "An upper bound C ≤ 0.380854886984108345 for the Erdős minimum overlap constant", Zenodo,
2026, DOI: 10.5281/zenodo.25139346 (all versions; it resolves to the latest). Please also cite the work it refines: kantrarian (comment on teorth/optimizationproblems pull request #754), Barisser (gist barisser/1191bb913ef9d715a1ca25bb0e6edbf1, pull request #759), Ivers (Zenodo 10.5281/zenodo.25130509),
QUANTÆGIS (github.com/quantaegis-research/erdos-minimum-overlap) and Corollary Labs
(github.com/corollarylabs/erdos-minimum-overlap-c5).
