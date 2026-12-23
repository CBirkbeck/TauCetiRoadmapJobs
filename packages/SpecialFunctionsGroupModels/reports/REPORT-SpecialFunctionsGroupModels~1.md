Triage (claude) of REPORT-SpecialFunctionsGroupModels~1 at 2859b66
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SpecialFunctionsGroupModels/README.md`, Layer 1,
section 1.4, second bullet (still present verbatim on main): for measurable `β` with `|β| = 1`,
multiplication by `β` is a unitary equivalence between `multiplierRep μ α` and
`multiplierRep μ (coboundaryTwist β α)`. Section 1.4 states no hypothesis on the action or on `μ`;
its only stated need is "1.2–1.3". In 1.3 the hypotheses on the action are attached to individual
bullets (`exists_multiplierRepresentation`: quasi-measure-preserving action; the unitarity
criterion: quasi-invariant σ-finite `μ`), not to the layer, so none of them is inherited by 1.4.
The bullet has no pin in `TauCetiRoadmap/SpecialFunctionsGroupModels/Suggested.lean` (only
`multiplierAction_coboundaryTwist`, the pointwise statement, is pinned there, and it is not
affected). So the bullet asserts the equivalence for an arbitrary action and an arbitrary measure.

**The definitions I read.** `multiplierRep` in `Suggested.lean` and in the pinned Tau Ceti
(`TauCeti/RepresentationTheory/Multiplier/Rep.lean`): the chosen continuous representation `U` on
`Lp ℂ 2 μ` with `(U g f : X → ℂ) =ᵐ[μ] multiplierAction α g f` for all `g`, `f` when one exists,
and the trivial representation otherwise. Here `f` on the right is the coercion of the class,
`MeasureTheory.AEEqFun.cast` in the pinned Mathlib
(`Mathlib/MeasureTheory/Function/AEEqFun.lean`), which returns the constant function whenever
the class has a constant representative.

**Counterexample, worked by hand (mine, not the reporter's).** The statement is not merely
unprovable without the hypothesis: it is false.

- `X = {0, 1}` with the discrete σ-algebra, `G = ℤ/2 = {1, s}` (discrete) swapping the two
  points, `μ` the Dirac mass at `0`. The swap moves the null set `{1}` onto `{0}`, of measure 1,
  so the action is not quasi-measure-preserving.
- Every class in `L²(μ)` is the class of a constant, so its coercion is the constant function
  `c` with `c` its value at `0`; `L²(μ) ≅ ℂ`. Hence `multiplierAction α g f` is `x ↦ α(g, x) c`,
  and a representation `U` realizes `α` exactly when `U(g)` is multiplication by `α(g, 0)`; one
  exists iff `g ↦ α(g, 0)` is a homomorphism `G → ℂˣ`.
- `α(g, x) = χ(g)` with `χ` the sign character (`χ(s) = −1`). This is a multiplier cocycle of
  modulus 1, and `multiplierRep μ α` is `χ` acting on `ℂ`.
- `β(0) = 1`, `β(1) = i`: measurable, `|β| = 1` everywhere. Then
  `coboundaryTwist β α s 0 = β(0) α(s, 0) / β(s⁻¹ • 0) = −1/i = i` and
  `coboundaryTwist β α 1 0 = 1`. Since `i² = −1 ≠ 1`, `g ↦ coboundaryTwist β α g 0` is not a
  homomorphism, no representation realizes the twist, and `multiplierRep μ (coboundaryTwist β α)`
  is the trivial representation.
- Multiplication by `β` on `L²(μ)` is the identity (`β(0) = 1`), so it would have to carry `χ` to
  the trivial representation on `ℂ`; `χ(s) = −1 ≠ 1`. Indeed no unitary equivalence at all exists
  between the two.

So the anchor is false as written, with every stated hypothesis (measurable `β`, `|β| = 1`,
even `α` a cocycle) satisfied.

**The hypothesis repairs it.** If every translation `x ↦ g • x` maps `ae μ` to `ae μ` (null sets
pull back to null sets), then the a.e. identities "representative of `β f` equals `β` times
representative of `f`" and `β ≠ 0` may be evaluated at `g⁻¹ • x`, and the pointwise identity of
`multiplierAction_coboundaryTwist` passes to classes; the same argument with `β⁻¹` shows that a
realization of the twist gives one of `α`, so the two existence cases match and in the
non-existence case both sides are trivial. I read this proof in the diff of the linked pull
request (as data): `TauCeti.multiplierRep_coboundaryTwist` in
`TauCeti/RepresentationTheory/Multiplier/Coboundary.lean` there has hypotheses
`AEStronglyMeasurable β μ`, `∀ᵐ x ∂μ, ‖β x‖ = 1` and
`hquasi : ∀ g, Tendsto (g • ·) (ae μ) (ae μ)`, and concludes
`multiplierRep μ (coboundaryTwist β α) = ContinuousLinearEquiv.congr (multiplication by β) (multiplierRep μ α)`.
The declaration is newer than the pin (the pinned Tau Ceti has `multiplierRep` but no
`coboundaryTwist`), so I did not elaborate it; the argument is checked by hand above.

**Taken from the reporter:** only the location of the anchor and the name of the replacing
declaration. The reporter's account says the statement "can be neither proved nor refuted"
without the hypothesis; that part is too weak — the Dirac example refutes it, because Mathlib's
coercion fixes the representative of a constant class.

## Correction

Layer 1, section 1.4 of `TauCetiRoadmap/SpecialFunctionsGroupModels/README.md`, second bullet of
the "Prove" list. Restate it with the hypothesis on the action, for instance:

- for an action whose translations are quasi-measure-preserving for `μ` (each `x ↦ g • x` pulls
  `μ`-null sets back to `μ`-null sets, the hypothesis of `exists_multiplierRepresentation` in
  1.3; it holds in particular when `μ` is quasi-invariant in the sense of 1.1 for a measurable
  action), and for `β` measurable with `|β| = 1` (almost everywhere suffices for both),
  multiplication by `β` is a unitary equivalence between `multiplierRep μ α` and
  `multiplierRep μ (coboundaryTwist β α)` (`multiplierRep_coboundaryTwist`).

Optionally add to the checks of 1.4 the negative control above: for the Dirac mass at a point of
a two-point space swapped by `ℤ/2`, `α` the sign character and `β = (1, i)`, `multiplierRep μ α`
is the sign character while the twist is realized by no representation, so the equivalence fails
without the hypothesis.

Nothing else changes: the first bullet of 1.4 (`multiplierAction_coboundaryTwist`), its pin in
`TauCetiRoadmap/SpecialFunctionsGroupModels/Suggested.lean`, and the existing checks of 1.4
(translation on `ℝ` with Lebesgue measure is measure-preserving) stand as written.
