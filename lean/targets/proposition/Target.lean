import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
    (∀ x y, (∀ z, G.Adj x z ↔ G.Adj y z) → x = y) ∧
    ¬ (∀ (B : Type) [NormedRing B] [NormedAlgebra ℂ B] [StarRing B] [CompleteSpace B]
        [Nontrivial B],
      (∀ b : B, ‖star b * b‖ = ‖b‖ ^ 2) →
      (∀ (c : ℂ) (b : B), star (c • b) = star c • star b) →
      let adjacency : Matrix (Fin n) (Fin n) ℂ := G.adjMatrix ℂ
      let adjacencyOverB : Matrix (Fin n) (Fin n) B := adjacency.map (algebraMap ℂ B)
      let hasActionMatrix : ((Fin n → ℂ) →ₐ[ℂ] (Fin n → B)) → Prop := fun ρ =>
        let U : Matrix (Fin n) (Fin n) B := fun i j => ρ (Pi.single j 1) i
        (∀ i j, star (U i j) = U i j) ∧
        (∀ j, Finset.univ.sum (fun i => U i j) = 1) ∧
        (∀ i k j, i ≠ k → U i j * U k j = 0) ∧
        U * adjacencyOverB = adjacencyOverB * U
      ∀ (ρ₁ ρ₂ : (Fin n → ℂ) →ₐ[ℂ] (Fin n → B)),
        hasActionMatrix ρ₁ → hasActionMatrix ρ₂ →
        (∀ f, ρ₁ (adjacency.mulVec f) = ρ₂ (adjacency.mulVec f)) → ρ₁ = ρ₂)
