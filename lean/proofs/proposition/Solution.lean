-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.BochniakChelstowskiKasprzakSoltanQuantumTwins

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  classical
  unfold wishpool_target_prop
  rintro ⟨n, G, twinFree, differentActions⟩
  apply differentActions
  intro B _ _ _ _ _ _ _
  dsimp only
  intro ρ₁ ρ₂ _ _ agree
  refine D5.S3.Quantum.BochniakChelstowskiKasprzakSoltanQuantumTwins.algHom_eq_of_adjacency_eq
    G twinFree ρ₁ ρ₂ ?_
  intro f
  change ρ₁ ((G.adjMatrix ℂ).mulVec f) = ρ₂ ((G.adjMatrix ℂ).mulVec f)
  exact agree f
