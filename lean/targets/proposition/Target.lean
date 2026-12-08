import Mathlib.Basic.Real.Basic
import Mathlib.Logic.Equiv.Fin.Rotate

/-- Cyclic nearest-neighbor site equations (6), using zero-based indices. -/
def EncisoLastSite.Sites {N : ℕ} (ξ : Fin N → ℝ) : Prop :=
  ∀ i, ξ i = 1 / (ξ i - ξ ((finRotate N).symm i)) +
    1 / (ξ i - ξ ((finRotate N) i))

/-- Enciso–Finkel–González-López–Rodríguez, arXiv:0704.3046v1, §2, pp. 9–10. -/
def wishpool_target_prop : Prop :=
  ∀ B : ℝ, ∃ N₀ : ℕ, ∀ N ≥ N₀, ∀ ξ : Fin N → ℝ, ∀ hN : 3 ≤ N,
    StrictMono ξ → EncisoLastSite.Sites ξ → B < ξ ⟨N - 1, by omega⟩
