import Mathlib.Analysis.Convex.DoublyStochasticMatrix
import Mathlib.Analysis.Real.Sqrt

open scoped BigOperators

/-- The bistochasticity and distinct-pair inequalities of Definition 7. -/
def IsBraceletBistochastic {d : ℕ} (B : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  B ∈ doublyStochastic ℝ (Fin d) ∧
  (∀ k l : Fin d, k ≠ l →
    2 * (⨆ j, Real.sqrt (B j k * B j l)) ≤ ∑ j, Real.sqrt (B j k * B j l)) ∧
  (∀ j k : Fin d, j ≠ k →
    2 * (⨆ l, Real.sqrt (B j l * B k l)) ≤ ∑ l, Real.sqrt (B j l * B k l))

/-- Conjecture 9 of Rajchel-Mieldzioć, Korzekwa, Puchała and Życzkowski. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, IsBraceletBistochastic (1 : Matrix (Fin d) (Fin d) ℝ) ∧
    ∀ A B : Matrix (Fin d) (Fin d) ℝ,
      IsBraceletBistochastic A → IsBraceletBistochastic B →
        IsBraceletBistochastic (A * B)
