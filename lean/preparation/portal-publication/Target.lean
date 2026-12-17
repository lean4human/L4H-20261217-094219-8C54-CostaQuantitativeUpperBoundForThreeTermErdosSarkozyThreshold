import Mathlib

/-- A subset sum of `A`, allowing the empty subset. -/
def erdosSarkozyIsSubsetSum (A : Finset ℕ) (x : ℕ) : Prop :=
  ∃ B : Finset ℕ, B ⊆ A ∧ B.sum id = x

/-- The subset sums contain no `k`-term progression with positive common difference. -/
def erdosSarkozySubsetSumsAPFree (k : ℕ) (A : Finset ℕ) : Prop :=
  ¬ ∃ x d : ℕ, 0 < d ∧ ∀ i : ℕ, i < k → erdosSarkozyIsSubsetSum A (x + i * d)

/-- For `k ≥ 3` and `n ≥ 1`, the least admissible upper endpoint. -/
noncomputable def erdosSarkozyAPThreshold (k n : ℕ) : ℕ :=
  sInf {N : ℕ | ∃ A : Finset ℕ,
    A.card = n ∧ A ⊆ Finset.Icc 1 N ∧ erdosSarkozySubsetSumsAPFree k A}

/-- Simone Costa, arXiv:2609.06303v2, Theorem 1.1, inequality (1). -/
def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ n₀ : ℕ, 0 < n₀ ∧
    ∀ n : ℕ, n₀ ≤ n →
      (erdosSarkozyAPThreshold 3 n : ℝ) ≤
        ((511 : ℝ) / 1000 + ε) * ((3 : ℝ) ^ n / Real.rpow (n : ℝ) (1 / 3 : ℝ))
