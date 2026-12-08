import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Nat.Prime.Defs

open PowerSeries

/-- The degree-m coefficient of the A363569 bilateral generating function over ℂ. -/
noncomputable def a363569Coeff (m : ℕ) : ℂ :=
  (∑ j ∈ Finset.range (m + 1),
    coeff m ((X : ℂ⟦X⟧) ^ j * (C Complex.I + X ^ j) ^ (2 * j))) +
  ∑ k ∈ Finset.Icc 1 m,
    coeff m ((X : ℂ⟦X⟧) ^ (2 * k ^ 2 - k) *
      ((1 + C Complex.I * X ^ k) ^ (2 * k))⁻¹)

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, p.Prime → 3 < p →
    a363569Coeff p = (p : ℂ) * (-1 : ℂ) ^ ((p - 1) / 2) - 1
