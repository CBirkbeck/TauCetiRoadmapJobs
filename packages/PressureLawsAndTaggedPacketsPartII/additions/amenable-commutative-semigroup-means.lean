/-- **Invariant means on commutative semigroups.** A nonempty commutative semigroup `M`, written
additively, with the discrete topology, carries a real linear functional on `M →ᵇ ℝ` that takes
the value `1` at `1`, is nonnegative on nonnegative functions, and is invariant under every
translation `x ↦ x + a`. No neutral element is assumed (README §9.7). -/
theorem TauCetiRoadmap.AmenableGroups.exists_add_invariant_mean_of_addCommSemigroup
    (M : Type*) [AddCommSemigroup M] [Nonempty M] [TopologicalSpace M] [DiscreteTopology M] :
    ∃ m : BoundedContinuousFunction M ℝ →ₗ[ℝ] ℝ, m 1 = 1 ∧
      (∀ f : BoundedContinuousFunction M ℝ, 0 ≤ f → 0 ≤ m f) ∧
      ∀ (a : M) (f : BoundedContinuousFunction M ℝ),
        m (f.compContinuous ⟨fun x => x + a, continuous_of_discreteTopology⟩) = m f := by
  sorry
