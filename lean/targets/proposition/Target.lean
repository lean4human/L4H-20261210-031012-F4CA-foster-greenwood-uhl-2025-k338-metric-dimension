import Mathlib

/-- Two vertices are adjacent exactly when all three coordinates differ. -/
def K338Import.graph (n : ℕ) : SimpleGraph ((Fin 3 × Fin 3) × Fin n) where
  Adj u v := u.1.1 ≠ v.1.1 ∧ u.1.2 ≠ v.1.2 ∧ u.2 ≠ v.2
  symm := by
    constructor
    intro u v h
    exact ⟨Ne.symm h.1, Ne.symm h.2.1, Ne.symm h.2.2⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- Every pair of distinct vertices has different distances to some landmark. -/
def K338Import.Resolves {V : Type*} (G : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ u v : V, u ≠ v → ∃ w ∈ S, G.dist u w ≠ G.dist v w

/-- Take the infimum of the attainable resolving-set sizes in the naturals. -/
noncomputable def K338Import.metricDimension {V : Type*} (G : SimpleGraph V) : ℕ :=
  sInf {k : ℕ | ∃ S : Finset V, S.card = k ∧ K338Import.Resolves G S}

/-- The exact metric dimension for the graph in Example 5.2. -/
def wishpool_target_prop : Prop :=
  K338Import.metricDimension (K338Import.graph 8) = 16
