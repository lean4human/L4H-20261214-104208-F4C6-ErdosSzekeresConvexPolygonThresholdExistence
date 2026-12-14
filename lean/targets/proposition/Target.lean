import Mathlib

def wishpool_target_prop : Prop := (
let Plane := EuclideanSpace ℝ (Fin 2)
∀ n : ℕ, 3 ≤ n →
  ∃ N : ℕ, ∀ P : Finset Plane, P.card = N →
    (∀ a b c : Plane, a ∈ (P : Set Plane) → b ∈ (P : Set Plane) →
      c ∈ (P : Set Plane) → a ≠ b → b ≠ c → a ≠ c →
        ¬ Collinear ℝ ({a, b, c} : Set Plane)) →
    ∃ Q : Finset Plane, Q.card = n ∧ (Q : Set Plane) ⊆ (P : Set Plane) ∧
      (∀ q ∈ (Q : Set Plane), q ∉ convexHull ℝ ((Q : Set Plane) \ {q}))
)
