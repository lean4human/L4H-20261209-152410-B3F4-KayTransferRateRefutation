import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/- Definitions adapted from TrureTuring (Apache-2.0),
   D5/S3/Quantum/Dynamics/KayTransferRateRefutation.lean at
   0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5. -/

/-- The perfect state transfer condition of Eqn. (st_cond) of arXiv:0903.4274v3 for the levels
`lam 0, …, lam (N - 1)` and the transfer time `t₀`: every gap between consecutive levels is
`(2 m + 1) π / t₀` for a positive integer `m`, which may vary with the gap. -/
def KayTransferRate.SpectrumCondition {N : ℕ} (lam : Fin N → ℝ) (t₀ : ℝ) : Prop :=
  0 < t₀ ∧ ∃ m : ℕ → ℕ, ∀ n : ℕ, ∀ h : n + 1 < N,
    0 < m n ∧
      lam ⟨n + 1, h⟩ - lam ⟨n, Nat.lt_of_succ_lt h⟩ = (2 * (m n : ℝ) + 1) * Real.pi / t₀

/-- `B'(λ_n) = ∏_{j ≠ n} (λ_n - λ_j)`, the derivative of `B(λ) = ∏_j (λ - λ_j)` at `λ_n`. -/
def KayTransferRate.derivativeAt {N : ℕ} (lam : Fin N → ℝ) (n : Fin N) : ℝ :=
  ∏ j : Fin N with j ≠ n, (lam n - lam j)

/-- The level `n` lies in the residue class `k` modulo `M`: the real number
`(t₀ / π) (λ_n - λ_1)` is an integer congruent to `k` modulo `M`. -/
def KayTransferRate.InClass {N : ℕ} (lam : Fin N → ℝ) (t₀ : ℝ) (M k : ℕ) (n : Fin N) : Prop :=
  ∃ z : ℤ, t₀ / Real.pi * (lam n - lam ⟨0, n.pos⟩) = (z : ℝ) ∧ z % (M : ℤ) = (k : ℤ)

open Classical in
/-- `R_k = ∑ (-1)^n / B'(λ_n)` of Eqn. (rate_cond), summed over the levels of the residue class
`k` modulo `M`; the sign uses the source's index, which starts at one. -/
noncomputable def KayTransferRate.rateSum {N : ℕ} (lam : Fin N → ℝ) (t₀ : ℝ) (M k : ℕ) : ℝ :=
  ∑ n : Fin N with KayTransferRate.InClass lam t₀ M k n, (-1 : ℝ) ^ (n.val + 1) / KayTransferRate.derivativeAt lam n

/-- The condition of the rate lemma: all `R_k` for `k = 0, …, M - 1` are equal. -/
def KayTransferRate.RateCondition {N : ℕ} (lam : Fin N → ℝ) (t₀ : ℝ) (M : ℕ) : Prop :=
  ∀ k < M, ∀ k' < M, KayTransferRate.rateSum lam t₀ M k = KayTransferRate.rateSum lam t₀ M k'

/-- Kay's transfer-rate conjecture: no nonempty spectrum fulfilling the perfect state transfer
condition fulfils the condition of the rate lemma for an integer `M > 2`. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 0 < N → ∀ (lam : Fin N → ℝ) (t₀ : ℝ), KayTransferRate.SpectrumCondition lam t₀ →
    ∀ M : ℕ, 2 < M → ¬ KayTransferRate.RateCondition lam t₀ M
