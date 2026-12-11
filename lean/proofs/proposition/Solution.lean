-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.BochniakChelstowskiKasprzakSoltanQuantumTwins

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  unfold wishpool_target_prop
  rintro ⟨n, G, twinFree, differentActions⟩
  apply differentActions
  intro B _ _ _ _ _ _ _ ρ₁ ρ₂ _ _ agree
  exact D5.S3.Quantum.BochniakChelstowskiKasprzakSoltanQuantumTwins.algHom_eq_of_adjacency_eq
    G twinFree ρ₁ ρ₂ (fun f => agree f)
