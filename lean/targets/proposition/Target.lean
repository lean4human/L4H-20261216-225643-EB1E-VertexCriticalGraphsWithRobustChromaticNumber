import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (k : ℕ), 4 ≤ k → ∀ (r : ℕ), 1 ≤ r →
    ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
      G.chromaticNumber = k ∧
      (∀ v : Fin n, (G.induce {w : Fin n | w ≠ v}).chromaticNumber < k) ∧
      (∀ A : Finset (Sym2 (Fin n)),
        (↑A : Set (Sym2 (Fin n))) ⊆ G.edgeSet →
        A.card ≤ r →
        (G.deleteEdges (↑A : Set (Sym2 (Fin n)))).chromaticNumber = k)
