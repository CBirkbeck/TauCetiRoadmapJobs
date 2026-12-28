Triage (claude) of REPORT-TemperleyLieb~4 at ece7efb
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/TemperleyLieb/README.md` §3.1a (Layer 3, "The `R`-linear
universal property") pins, in its Lean block, a functor `TLCat.lift R δ V hδ` with the instances
`Monoidal` and `Linear R`, and

    theorem TLCat.lift_unique (G : TLCat R δ ⥤ C) [G.Monoidal] [G.Linear R]
        (e : G.obj (TLCat.of 1) ≅ V) (he : SendsSelfDuality G V e) :
        ∃ i : G ≅ TLCat.lift R δ V hδ, NatTrans.IsMonoidal i.hom ∧ ...

The anchor is unchanged on main at `ece7efb` (README line 556). The surrounding prose says the
declarations "are stated among `R`-linear strong monoidal functors", so the intent is additive
functors, but the pinned signature is the only statement of the hypotheses on `G`, and it has no
additivity. `TauCetiRoadmap/TemperleyLieb/Suggested.lean` does not state `TLCat.lift_unique`, so
only the README is affected.

What I checked myself.

- Pinned Mathlib, `Mathlib/CategoryTheory/Linear/LinearFunctor.lean`: `Functor.Linear R F` is a
  class with the single field `map_smul : F.map (r • f) = r • F.map f`. It does not extend and does
  not take as a parameter `Functor.Additive` (`Mathlib/CategoryTheory/Preadditive/AdditiveFunctor.lean`,
  single field `map_add`). Its docstring starts "An additive functor `F` is `R`-linear provided",
  but additivity is not part of the binders. So `[G.Monoidal] [G.Linear R]` does not give
  `G.map (f + g) = G.map f + G.map g`.
- The counterexample, by hand. `R = 𝔽₂`, `δ = 0`, `C` the `𝔽₂`-vector spaces (which carry all six
  target binders of §3.1a), `W = 𝔽₂²` with coevaluation `e₁ ⊗ e₂ + e₂ ⊗ e₁` and evaluation
  `ev(e₁, e₂) = ev(e₂, e₁) = 1`, `ev(eᵢ, eᵢ) = 0`.
  - Snake: `x ↦ ev(x, e₁) e₂ + ev(x, e₂) e₁` is the identity on `e₁` and `e₂`. Circle:
    `ev(e₁, e₂) + ev(e₂, e₁) = 1 + 1 = 0 = δ`. So `W` is a self-duality with circle `δ`.
  - Let `E : TL(𝔽₂, 0) ⥤ C` be the additive `𝔽₂`-linear strong monoidal functor attached to `W`
    (the linear extension of §2.6's functor; it exists independently of how `TLCat.lift` is
    defined). Let `T : C ⥤ C`, `X ↦ X ⊗ X`, `f ↦ f ⊗ f`. `T` is the diagonal `C ⥤ C × C` followed
    by `⊗ : C × C ⥤ C`, and the tensor functor of a symmetric monoidal category is strong
    monoidal, so `T` is a strong monoidal functor, and so is `G = E ⋙ T`.
  - `G.map (r • f) = r² • G.map f = r • G.map f` since `r² = r` in `𝔽₂`. So `G.Linear 𝔽₂` holds
    in Mathlib's sense.
  - A strong monoidal functor carries an exact pairing to an exact pairing. Give
    `V = G.obj (of 1) = W ⊗ W` the transported pairing and take `e` the identity; then
    `SendsSelfDuality G V e` holds by construction, and the circle of `V` is
    `ε G ≫ G.map (cup ≫ cap) ≫ η G = ε G ≫ G.map (0 • 𝟙) ≫ η G = 0`, using only `map_smul`. So
    `hδ` holds and every hypothesis of the pinned `TLCat.lift_unique` is satisfied.
  - `G` is not additive. On `of 2`, with `f = 𝟙` and `g = cap ≫ cup` (the element `e₁` of the
    README's Checks in §3.1), `a = E f` is the identity of `W ⊗ W` (rank 4) and `b = E g` is
    coevaluation after evaluation (rank 1), so `a`, `b` are linearly independent. Then
    `G (f + g) − G f − G g = a ⊗ b + b ⊗ a`, which is nonzero: `a ⊗ b` and `b ⊗ a` are
    independent in `End(X) ⊗ End(X)`, which embeds in `End(X ⊗ X)` for finite-dimensional `X`.
  - Additivity is invariant under natural isomorphism (conjugating by the components is additive).
    If the pinned statement held, it would give `G ≅ TLCat.lift R δ V hδ`, and applied to the
    additive linear extension `G'` attached to the same `V` (with its own object isomorphism,
    which sends the self-duality) it would give `G' ≅ TLCat.lift R δ V hδ`; hence `G ≅ G'` with
    `G'` additive and `G` not. So the statement is false whatever functor `TLCat.lift` is, and in
    particular false for the intended one.
- The statement is not a choice the roadmap may make: it is a false theorem, not a more general
  true one. The diagram-level `TLDiagCat.lift_unique` of §2.6 is unaffected (no addition there).

What I take from the reporter, read as data. TauCeti pull request 22586, merged as commit
`1404914` (newer than the pinned Tau Ceti, which has no `TLCat.lift`): in
`TauCeti/Algebra/TemperleyLieb/Category/Lift.lean` at that commit I read
`instance : (lift R δ V hδ).Additive` next to the `Monoidal` and `Linear R` instances, and
`theorem lift_unique (G : TLCat R δ ⥤ C) [G.Monoidal] [G.Additive] [G.Linear R] (e : ...) (he : ...)`
with the conclusion of the roadmap unchanged. The same file's
`coevaluation_comp_evaluation_of_sendsSelfDuality` keeps only `[G.Monoidal] [G.Linear R]`, which
agrees with the computation of the circle above. The counterexample in the report is the one
verified above; nothing else of the report is relied on.

## Correction

Layer 3, §3.1a of `TauCetiRoadmap/TemperleyLieb/README.md`:

- In the Lean block, `TLCat.lift_unique` takes an additive functor: its binders on `G` are
  `[G.Monoidal] [G.Additive] [G.Linear R]`; the explicit arguments and the conclusion stay as they
  are.
- In the same block, list the instance `(TLCat.lift R δ V hδ).Additive` with the `Monoidal` and
  `Linear R` instances, so that the lift is itself one of the functors the uniqueness statement
  ranges over.
- In the prose, say once that "`R`-linear functor" in this section means additive and compatible
  with scalars, i.e. Mathlib's `Functor.Additive` together with `Functor.Linear R`, since
  `Functor.Linear` alone is only compatibility with scalars; and add `Functor.Additive` to the
  Mathlib names under *Needs*.
- Optionally a Check recording why: over `𝔽₂` with `δ = 0`, the additive functor attached to `𝔽₂²`
  with coevaluation `e₁ ⊗ e₂ + e₂ ⊗ e₁`, followed by `X ↦ X ⊗ X`, is strong monoidal, commutes
  with scalars, sends the self-duality of one point to one with circle `0`, and is not additive.

Within this README, `TLCat.lift_unique` is named only in §3.1a; the other sections that cite §3.1a
cite `TLCat.lift`, which is additive, so no other item of this roadmap changes. I did not check
consuming roadmaps (the README lists `QuantumGroups` as a consumer of `TLCat.lift`): where one of
them invokes uniqueness for a given `G`, that `G` needs `[G.Additive]` as well. No item is deleted
and `Suggested.lean` needs no change.
