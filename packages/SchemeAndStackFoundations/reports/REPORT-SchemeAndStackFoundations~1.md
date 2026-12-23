Triage (claude) of REPORT-SchemeAndStackFoundations~1 at 9ca6df2
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is unchanged on main (`TauCetiRoadmap/SchemeAndStackFoundations/README.md`,
§1.8, lines 3074–3076; the diff from the reporter's commit to main touches only `STATUS.md`,
`PROGRESS.md` and `metadata.toml`). §1.8 makes three roadmap-owned declarations part of the target:
`AlgSpace.pullbackObj`, *pullbackFst* and `pullbackSnd`. The `*Lean:*` line (3127–3130) lists
`Spaces.AlgSpace.pullbackObj` and `Spaces.AlgSpace.pullbackSnd` as pinned names, and the pinned
headline `EtaleLocal.baseChange` in `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean`
(lines 566–593) concludes `EtaleLocal P (AlgSpace.pullbackSnd f g)`, where `pullbackObj f g` is the
presheaf pullback of `ι f`, `ι g` with the proof `isAlgebraicSpace_pullback`, and `pullbackSnd` is
`ObjectProperty.homMk (pullback.snd f.hom g.hom)`.

**What I checked myself.**

- Pinned Mathlib, `Mathlib/CategoryTheory/Limits/FullSubcategory.lean:79` and `:89`: for an object
  property `P` with `P.IsClosedUnderLimitsOfShape J` and `HasLimitsOfShape J C`, the instances
  `createsLimitsOfShapeFullSubcategoryInclusion` and `hasLimitsOfShape_of_closedUnderLimits` give
  `CreatesLimitsOfShape J P.ι` and `HasLimitsOfShape J P.FullSubcategory`. So once algebraic spaces are
  closed under `WalkingCospan`-limits, `AlgSpace` has Mathlib's `pullback f g`, `pullback.fst`,
  `pullback.snd`, `pullback.lift`, `IsPullback`, with no further definition.
- Pinned Tau Ceti, `TauCeti/AlgebraicGeometry/AlgebraicSpace/Category.lean:39`: `Spaces.AlgSpace` is
  already `ObjectProperty.FullSubcategory IsAlgebraicSpace`, with `AlgSpace.toPresheaf` the inclusion.
  The pin has no `AlgebraicSpace/Pullback.lean`: the closure instance is newer than the pin.
- The merged commit `193019bf` of TauCeti#62033, read as data
  (`TauCeti/AlgebraicGeometry/AlgebraicSpace/Pullback.lean`): `isAlgebraicSpace_pullback` (line 136;
  `H` only an fppf sheaf with representable diagonal, which the roadmap's hypothesis
  `IsAlgebraicSpace H` implies) and the instance
  `ObjectProperty.IsClosedUnderLimitsOfShape IsAlgebraicSpace WalkingCospan` (line 151), then
  `IsClosedUnderFiniteLimits` and `CreatesFiniteLimits toPresheaf`. The example file has
  `(pullback f g).obj ≅ pullback f.hom g.hom` by `PreservesPullback.iso toPresheaf f g`. No
  `pullbackObj`, `pullbackFst` or `pullbackSnd` is declared, and the pull request says so on purpose.
- The mathematics of the replacement. The inclusion `AlgSpace → SchemePresheaf` is fully faithful and
  the presheaf fibre product of algebraic spaces is an algebraic space, so the roadmap's
  `(pullbackObj f g, pullbackFst, pullbackSnd)` is a pullback cone in `AlgSpace`; every other pullback
  cone, in particular Mathlib's chosen `pullback f g`, differs from it by a unique isomorphism
  commuting with both projections. `EtaleLocal P` is invariant under such an isomorphism `e` of the
  source: a witness square `(U, V, a, b, h)` for `snd` gives the witness `(U, V, a ≫ e, b, h)`, and
  an étale atlas composed with an isomorphism is an étale atlas. Hence the statement about
  `AlgSpace.pullbackSnd f g`, the statement about Mathlib's `pullback.snd f g`, and the statement
  "`EtaleLocal P snd` for every `IsPullback fst snd f g` in `AlgSpace`" are equivalent; nothing is
  lost by dropping the wrappers.
- No other roadmap on main cites `AlgSpace.pullbackObj`, `AlgSpace.pullbackSnd` or *pullbackFst*
  (grep of every README, `Suggested.lean` and JSON under `TauCetiRoadmap/`); the names are used only in
  §1.8 and its pin. The correction renames nothing a consumer imports.

**Why this is a defect and not a permitted choice.** The three names are a second API for an object
Mathlib already provides on this very category, with a canonical comparison and no added content; the
roadmap lists two of them as Lean targets and states a headline in terms of one. The library has
declined them, so as written the `*Lean:*` line cannot be met and `EtaleLocal.baseChange` cannot be
closed with the pinned conclusion. The statement is right in substance (fibre products exist, `P`
passes to the second projection); the named definitions are what is wrong.

**Taken from the reporter, not re-derived:** that the wrappers were declined under a reuse finding on
TauCeti#42682 (I read only its mention in the body of TauCeti#62033), and that the merged file
elaborates (I read its source, I did not build it). I did not elaborate the corrected pin below; the
brief gives no Lean command for this job.

One point where the reporter's suggestion needs adjusting: at the roadmap's current Tau Ceti pin the
closure instance does not exist, so `pullback.snd f g` for `f g` in `AlgSpace` has no `HasPullback`
instance in `Suggested.lean`. The `IsPullback` form below needs no instance and is statable at the pin.

## Correction

Layer 1, §1.8 "Fibre products and étale-local properties of morphisms".

`TauCetiRoadmap/SchemeAndStackFoundations/README.md`:

- Opening paragraph, second sentence: `EtaleLocal.baseChange` should conclude `EtaleLocal P snd` for
  every pullback square `IsPullback fst snd f g` in `AlgSpace` (in particular for Mathlib's
  `pullback.snd f g`), in place of `EtaleLocal P (AlgSpace.pullbackSnd f g)`. Hypotheses and route
  stay as written.
- The anchor sentence should say: fibre products in `AlgSpace` are Mathlib's `Limits.pullback`,
  `pullback.fst`, `pullback.snd` and `IsPullback`, available because algebraic spaces are closed under
  fibre products of presheaves (`isAlgebraicSpace_pullback`, giving
  `IsClosedUnderLimitsOfShape IsAlgebraicSpace WalkingCospan`) and created by `AlgSpace.toPresheaf`;
  the roadmap names no wrapper. The roadmap-owned fibre-product API is then
  `isAlgebraicSpace_pullback`, the closure and creation instances, the comparison of the pullback in
  `AlgSpace` with the presheaf pullback (Mathlib's `PreservesPullback.iso` for `toPresheaf`),
  *ofScheme_preservesPullback* and *ofScheme_relativelyRepresentable*. The chart-product text after it
  is unchanged.
- First check ("the specified second pullback projection"): restate as: a consumer obtains `P` for
  the second projection of any pullback square in `AlgSpace`, in particular `pullback.snd f g`,
  directly from the theorem.
- `*Lean:*` line: `Spaces.isAlgebraicSpace_pullback`, `Spaces.EtaleLocal`,
  `Spaces.EtaleLocal.baseChange` (its conclusion is about the second projection of an arbitrary
  `IsPullback` square in `AlgSpace`); the comparisons with schemes and the rest of the `EtaleLocal`
  API remain specified in the README only. `Spaces.AlgSpace.pullbackObj`,
  `Spaces.AlgSpace.pullbackSnd` and the mention of *pullbackFst* go.

`TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean`, section `Spaces`:

- Remove the definitions `AlgSpace.pullbackObj` and `AlgSpace.pullbackSnd`.
- Restate `EtaleLocal.baseChange` with the same instance hypotheses on `P` as: for `F G H X : AlgSpace`,
  `f : F ⟶ H`, `g : G ⟶ H`, `fst : X ⟶ F`, `snd : X ⟶ G`, from `IsPullback fst snd f g` and
  `EtaleLocal P f` conclude `EtaleLocal P snd`. This is statable at the current pin; after a pin bump
  past TauCeti#62033 the `pullback.snd f g` form is its instance at `IsPullback.of_hasPullback f g`.
- `isAlgebraicSpace_pullback` is a completed item (TauCeti#62033) and stays; its pinned hypotheses
  are a special case of the merged statement.

Not part of this report, for the person correcting: the same section of `Suggested.lean` defines a
local `isAlgebraicSpace` and `AlgSpace` although the pinned Tau Ceti already has `Spaces.AlgSpace`
and `AlgSpace.toPresheaf` (`TauCeti/AlgebraicGeometry/AlgebraicSpace/Category.lean`); the corrected
pin can import that module and state the theorem on Tau Ceti's category.
