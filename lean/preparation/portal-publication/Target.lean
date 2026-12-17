import Mathlib

open Cardinal

def wishpool_target_prop : Prop :=
  ∃ (V : Type) (G : SimpleGraph V),
    G.chromaticCardinal = ℵ_ 1 ∧
    ∀ ε > (0 : ℝ), ∃ N : ℕ, 0 < N ∧ ∀ A : Finset V, N ≤ A.card →
      ∃ I : Finset V, I ⊆ A ∧ G.IsIndepSet (I : Set V) ∧
        (I.card : ℝ) > (A.card : ℝ) ^ (1 - ε)
