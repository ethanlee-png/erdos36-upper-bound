/-
Copyright 2026 J. P. Samar. Apache-2.0.
Palomar Challenge: Upper Bound of 0.380855628332898537 (N = 9,633,792, D = 2^50)
for Erdős's Minimum Overlap Problem (Erdős Problem #36 / C_{1b}).
-/
module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

@[expose] public section

namespace Erdos36UB

open MeasureTheory Set

/-- Exact continuous admissibility for Erdős #36 (`C_{1b}` on `teorth/optimizationproblems/constants/1b.html`):
    measurable `f : ℝ → ℝ`, `0 ≤ f ≤ 1`, supported on `[-1, 1]`, with `∫_{-1}^1 f = 1`. -/
def IsValidWitness (f : ℝ → ℝ) : Prop :=
  Measurable f ∧
  (∀ t : ℝ, 0 ≤ f t ∧ f t ≤ 1) ∧
  (∀ t : ℝ, t ∉ Icc (-1 : ℝ) 1 → f t = 0) ∧
  (∫ t in Icc (-1 : ℝ) 1, f t = 1)

/-- Complement `g(y) = (1 - f(y)) * 1_{[-1, 1]}(y)`. -/
noncomputable def complement (f : ℝ → ℝ) (y : ℝ) : ℝ :=
  if y ∈ Icc (-1 : ℝ) 1 then 1 - f y else 0

/-- Continuous overlap integral `M(f, x) = ∫_{-1}^1 f(t) g(t + x) dt`. -/
noncomputable def OverlapInt (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  ∫ t in Icc (-1 : ℝ) 1, f t * complement f (t + x)

/-- Exact rational upper bound from our `N = 9,633,792`, `D = 2^50` witness:
    `332222601068100449392864179047485921 / 872305872233851041593123383308976128`. -/
noncomputable def ubExact : ℝ :=
  (332222601068100449392864179047485921 : ℝ) / 872305872233851041593123383308976128

/-- 18-decimal strict upper bound `0.380855628332898537`. -/
noncomputable def ubDecimal : ℝ :=
  (380855628332898537 : ℝ) / 1000000000000000000

theorem erdos_36_upper_exact :
    ∃ f : ℝ → ℝ, IsValidWitness f ∧ ∀ x ∈ Icc (-2 : ℝ) 2, OverlapInt f x ≤ ubExact := by
  sorry

theorem erdos_36_upper_decimal :
    ∃ f : ℝ → ℝ, IsValidWitness f ∧ ∀ x ∈ Icc (-2 : ℝ) 2, OverlapInt f x < ubDecimal := by
  sorry

end Erdos36UB

end
