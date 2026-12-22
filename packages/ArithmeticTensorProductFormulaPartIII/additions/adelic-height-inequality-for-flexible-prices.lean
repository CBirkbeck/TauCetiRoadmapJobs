/-- README 11.4: `H` has the adelic height inequality at the tensor `T` when, for every finite set
`s` of places of `K` containing the infinite places, all reals `β_v` and every `δ > 0`, if for
infinitely many `k` every `v ∈ s` has some `Z_v` with `H(Z_v) ≤ k (H(T) - δ)` and an error
`T^⊗k - Z_v` with `normAbs v ≤ 2^(k β_v)` at every entry when `v` is finite, and with
`‖·‖_w ^ n_w ≤ 2^(k β_w)` when `v = w` is infinite, then `Σ_(v ∈ s) β_v ≥ 0`. In the notation of
the README `β_v = n_v a_v`. -/
def TauCetiRoadmap.ArithmeticTensorPrices.AdelicHeightInequality {K : Type*} [Field K]
    [NumberField K] {X : Type*} [DecidableEq X]
    (H : (S : Finset X) → CoordTensor K S → WithBot ℝ) (S : Finset X) (T : CoordTensor K S) :
    Prop :=
  ∀ (s : Finset (GlobalNumberFields.Place K)) (β : GlobalNumberFields.Place K → ℝ) (δ : ℝ),
    (∀ w : InfinitePlace K, Sum.inr w ∈ s) → 0 < δ →
    (∃ᶠ k in atTop, ∀ v ∈ s, ∃ Z : (∀ s, Fin ((npowRec k T).dim s)) → K,
      H S ⟨_, Z⟩ + ((k * δ : ℝ) : WithBot ℝ) ≤ k • H S T ∧
        match v with
        | .inl u => ∀ x, GlobalNumberFields.normAbs (Sum.inl u) ((npowRec k T).coeff x - Z x) ≤
            2 ^ (k * β (Sum.inl u))
        | .inr w => TauCetiRoadmap.ArithmeticTensorPrices.archNorm w ((npowRec k T).coeff - Z) ^
            ((w.mult : ℝ) / Module.finrank ℚ K) ≤ 2 ^ (k * β (Sum.inr w))) →
    0 ≤ ∑ v ∈ s, β v
