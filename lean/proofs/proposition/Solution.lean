import Target
import ErdosSzekeresThreshold

theorem wishpool_solution : wishpool_target_prop := by
  dsimp only [wishpool_target_prop]
  intro n hn
  refine ⟨Erdos107.erdosSzekeresUpper n, ?_⟩
  intro P hcard hgeneral
  have hn₂ : 2 ≤ n := by omega
  have hnoncollinear : Erdos107.NonTrilinear (P : Set Erdos107.Plane) := by
    intro a ha b hb c hc hab hbc hac
    exact hgeneral a b c ha hb hc hab hbc hac
  simpa only [Erdos107.HasConvexNGon, Erdos107.ConvexIndep] using
    (Erdos107.hasConvexNGon_of_nonTrilinear_and_card_ge
      hn₂ hnoncollinear (le_of_eq hcard.symm))
