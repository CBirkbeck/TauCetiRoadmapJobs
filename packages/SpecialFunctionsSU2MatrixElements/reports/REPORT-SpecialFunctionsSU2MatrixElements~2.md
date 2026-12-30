Triage (claude) of REPORT-SpecialFunctionsSU2MatrixElements~2 at bf45ba1
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/SpecialFunctionsSU2MatrixElements/Suggested.lean` §6.4
(unchanged between the reporter's `3c5c0564d90c` and `bf45ba1`; only `PROGRESS.md` and `STATUS.md` of
the folder differ) defines its own `convolution f₁ f₂ g = ∫ h, f₁ h * f₂ (h⁻¹ * g) ∂haarProb SU2`
and states with it `convolution_comm` (continuous bi-`T`-invariant `f₁, f₂` commute) and
`eq_matrixElement_zonal_iff` (eigenfunctions of `convolution f ·`). The README (§6.4, its Checks,
"Builds on" and "Exact supplier contracts") names `convolution` as the roadmap's own definition and
compares it only with the `L²` operator `TauCeti.convolutionCLM`.

What I checked myself.

- At the pin (`lake-manifest.json`: Tau Ceti `9843f4f`, committed 2026-12-11) there is no
  convolution of functions on a group: the pinned `TauCeti/MeasureTheory/Group/Convolution/` has no
  `Basic.lean`, and a search of the pinned Tau Ceti finds no `def mconvolution`, no `⋆ₘ`, no
  `IsGelfandPair` and no `Subgroup.BiInvariant`; only `TauCeti.convolutionCLM`
  (`TauCeti/RepresentationTheory/Compact/Convolution.lean`), which takes a continuous kernel and
  an `L²` class. So at the pin the local definition is not a copy of anything, the three
  prototypes are mathematically right, and nothing in §6.4 is false. The defect is staleness
  against Tau Ceti main, not an error at the pin.
- On Tau Ceti main (files read at the merge commit `f77c339`, as data):
  - `TauCeti/MeasureTheory/Group/Convolution/Basic.lean` (first added by `1036468d3e`,
    2026-12-17, six days after the pin) has
    `MeasureTheory.mconvolution (f g : G → 𝕜) (μ : Measure G) : G → 𝕜 := fun x ↦ ∫ y, f y * g (y⁻¹ * x) ∂μ`
    for `[RCLike 𝕜] [Mul G] [Inv G]`, with scoped notation `f ⋆ₘ[μ] g`. At `G = SU2`, `𝕜 = ℂ`,
    `μ = haarProb SU2` its body is the body of the roadmap's `convolution` symbol for symbol, so
    `convolution f₁ f₂ = f₁ ⋆ₘ[haarProb SU2] f₂` unfolds to the same term on both sides (compared
    by reading the two bodies; not elaborated).
  - `TauCeti/Algebra/Group/Subgroup/BiInvariant.lean`:
    `Subgroup.BiInvariant K f := ∀ a b : K, ∀ x, f (a * x * b) = f x`, which is the roadmap's
    hypothesis `∀ k₁ ∈ torus, ∀ k₂ ∈ torus, ∀ g, f (k₁ * g * k₂) = f g` with the membership
    packed into the subtype.
  - `TauCeti/MeasureTheory/Group/Convolution/GelfandPair.lean`:
    `MeasureTheory.Measure.IsGelfandPair μ K` is stated with `⋆ₘ[μ]` and `K.BiInvariant`, and
    `mconvolution_comm_of_forall_inv_mem_doubleCoset` gives commutativity for every left
    invariant measure from `∀ x, ∃ k₁ ∈ K, ∃ k₂ ∈ K, x⁻¹ = k₁ * x * k₂`, with no continuity or
    integrability hypothesis.
  - `TauCeti/RepresentationTheory/SU2/GelfandPair.lean`:
    `TauCeti.SU2.mconvolution_comm_of_biInvariant (μ : Measure SU2) [μ.IsMulLeftInvariant]
    (hfT : torus.BiInvariant f) (hhT : torus.BiInvariant h) : f ⋆ₘ[μ] h = h ⋆ₘ[μ] f` over any
    `RCLike` field. Specialised to `haarProb SU2` and `ℂ` it implies the pinned
    `convolution_comm` (the continuity hypotheses are simply unused), so the pin is true and is
    met in a stronger form. The same file states `exists_inv_eq_torus_mul_mul`
    (`g⁻¹ = k₁ * g * k₂`, the pinned criterion with the equation reversed),
    `isGelfandPair_torus`, and `exists_eq_matrixElement_iff_mconvolution_eq_smul`, which is the
    pinned `eq_matrixElement_zonal_iff` with `f ⋆ₘ[haarProb SU2] φ`, `torus.BiInvariant` and the
    two sides of the iff exchanged.
- Dropping continuity in `convolution_comm` is sound: by the criterion, `f₁`, `f₂` and
  `f₁ ⋆ₘ f₂` (bi-invariant for a left invariant measure) are fixed by `x ↦ x⁻¹`, and inversion
  reverses the convolution by a left translation of the integration variable, which is valid for
  the Bochner integral of any function (both sides are `0` together when the integrand is not
  integrable).
- Ownership. On the roadmap repository's main, no roadmap plans a convolution of functions on a
  locally compact group as a supplier of this one; SpecialFunctionsGroupModels §5.1 (a consumer:
  it cites §6.4 here as "the compact instance of its Gel'fand pairs") states its own `conv` and
  `IsGelfandPair`. The owner of the object is therefore Tau Ceti itself, and a second definition
  with the same body in this roadmap is a duplicate once the pin contains it.

What I take from the reporter (body of TauCeti pull request 72667, as data): that the equality
with `⋆ₘ[haarProb SU2]` holds by `rfl` and that the pinned `convolution_comm` is closed by
`mconvolution_comm_of_biInvariant` were checked by the reporter in a scratch file; I did not
elaborate either.

Limits. The reporter's phrase "duplicates main's" is accurate for Tau Ceti main only. The
replacement names do not exist at the roadmap's current pin, so the corrected `Suggested.lean`
compiles only once the pin is at or after Tau Ceti `f77c339` (the definition alone: `1036468d3e`).
No Lean was run for this triage; the prototypes below are not compiled.

## Correction

Kind: a pinned definition and its prototypes are true but stale; the definition is replaced by the
library's and the prototypes are restated with it. No completed item is deleted. To be applied
together with (or after) a pin that contains Tau Ceti `f77c339`.

`TauCetiRoadmap/SpecialFunctionsSU2MatrixElements/Suggested.lean`, Layer 6, §6.4:

- Remove the local `convolution`; write `f₁ ⋆ₘ[haarProb SU2] f₂` (`MeasureTheory.mconvolution`,
  scoped notation of `MeasureTheory`, already opened) wherever it occurs, and import
  `TauCeti.MeasureTheory.Group.Convolution.Basic` (and the Gel'fand-pair module for
  `Subgroup.BiInvariant`).
- `convolution_comm`: restate as commutativity of `⋆ₘ[haarProb SU2]` for `f₁ f₂ : SU2 → ℂ` with
  hypotheses `torus.BiInvariant f₁`, `torus.BiInvariant f₂` only; the two `Continuous` hypotheses
  go (the general statement is the true one). Upstream name:
  `TauCeti.SU2.mconvolution_comm_of_biInvariant`, which is more general still (any left invariant
  measure, any `RCLike` field).
- `eq_matrixElement_zonal_iff`: same statement with `f ⋆ₘ[haarProb SU2] φ = c • φ` and
  `torus.BiInvariant` for `φ` and `f`; continuity of `φ` and of the test functions `f` stays, it
  is part of the statement. Upstream name:
  `TauCeti.SU2.exists_eq_matrixElement_iff_mconvolution_eq_smul` (sides of the iff exchanged).
- `exists_torus_mul_mul_eq_inv` and `eq_matrixElement_zonal_iff_integral_mul_torusExp_mul` do not
  use `convolution` and need no change for this report (upstream they are
  `exists_inv_eq_torus_mul_mul` and `exists_eq_matrixElement_iff_integral_mul_torusExp_mul`).
- Supplier `#check`s: add `@MeasureTheory.mconvolution` and `@Subgroup.BiInvariant`.

`TauCetiRoadmap/SpecialFunctionsSU2MatrixElements/README.md`:

- §6.4, item "Convolution": no longer a definition of this roadmap; it says that convolution is
  Tau Ceti's `MeasureTheory.mconvolution` at the normalized Haar measure. Item "The commutative
  algebra": bi-`T`-invariant functions (`Subgroup.BiInvariant`) commute, with no continuity
  assumed. The zonal item and the Checks (`1 ⋆ 1 = 1`, the Schur product of matrix elements, the
  negative control at `d = 1`, the agreement with `TauCeti.convolutionCLM`) keep their content,
  written with `⋆ₘ[haarProb SU2]`.
- "Builds on" (the bullet on convolution on a compact group) and "Exact supplier contracts": add
  `MeasureTheory.mconvolution` and `Subgroup.BiInvariant` as consumed Tau Ceti declarations,
  beside `TauCeti.convolutionCLM`.

Downstream note for the person correcting: SpecialFunctionsGroupModels §5.1 states its own `conv`,
`IsBiInvariant` and `IsGelfandPair` with the same bodies as Tau Ceti main's
`MeasureTheory.mconvolution`, `Subgroup.BiInvariant` and `MeasureTheory.Measure.IsGelfandPair`;
that is outside this report and not triaged here.
