/-- **Semilinear systems: saturated subspaces are finitely many** (README §5.11(b)). Let `σ` be an
automorphism of a field `k` with finite fixed field, and `C_i` `σ`-semilinear endomorphisms of a
finite-dimensional `k`-vector space `E`. The subspaces `W` with `W = {v : C_i v ∈ W for all i}` are
finitely many. -/
theorem TauCetiRoadmap.PurityForFlatCohomology.finite_saturated_subspaces {k : Type*} [Field k]
    (σ : k ≃+* k) (hσ : {c : k | σ c = c}.Finite) {E : Type*} [AddCommGroup E] [Module k E]
    [FiniteDimensional k E] {ι : Type*} (C : ι → E →ₛₗ[σ.toRingHom] E) :
    {W : Submodule k E | ∀ v, v ∈ W ↔ ∀ i, C i v ∈ W}.Finite := by
  sorry

/-- **Semilinear systems: one finite cover of all chains** (README §5.11(c)). Let `σ` be an
automorphism of a field `k` with finite fixed field, and `C_i`, for `i` in a finite set, `σ`-semilinear
endomorphisms of a finite-dimensional `k`-vector space `E`. One finite set of subspaces of `E`
contains every chain `S` of subspaces each of whose members is `{v : C_i v ∈ r(i) for all i}` for
some members `r(i)` of `S`. -/
theorem TauCetiRoadmap.PurityForFlatCohomology.exists_finite_cover_of_chains {k : Type*} [Field k]
    (σ : k ≃+* k) (hσ : {c : k | σ c = c}.Finite) {E : Type*} [AddCommGroup E] [Module k E]
    [FiniteDimensional k E] {ι : Type*} [Finite ι] (C : ι → E →ₛₗ[σ.toRingHom] E) :
    ∃ P : Set (Submodule k E), P.Finite ∧ ∀ S : Set (Submodule k E), IsChain (· ≤ ·) S →
      (∀ W ∈ S, ∃ r : ι → Submodule k E, (∀ i, r i ∈ S) ∧ ∀ v, v ∈ W ↔ ∀ i, C i v ∈ r i) →
      S ⊆ P := by
  sorry
