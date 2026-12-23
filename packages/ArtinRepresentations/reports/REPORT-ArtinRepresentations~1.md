Triage (claude) of REPORT-ArtinRepresentations~1 at 5efbcb0
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/ArtinRepresentations/README.md` Layer 1.4 ("Operations
and their characters") lists, for Artin representations of `F`, "dual ρ on `Module.Dual ℂ V` with
character `g ↦ χ(g⁻¹) = conj χ(g)`". The anchor is still present on main at 5efbcb0. In this
roadmap an Artin representation is by definition a term of `ArtinRep F V`: the Carrier row of the
conventions table and Layer 1.1 fix `V` as a finite-dimensional complex normed space
(`[NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]`), and
`TauCetiRoadmap/ArtinRepresentations/Suggested.lean` pins the structure with exactly these instance
arguments, extending `ContRepresentation ℂ (Field.absoluteGaloisGroup F) V`, whose values are
continuous linear maps `V →L[ℂ] V`. The later layers use `dual ρ` as an `ArtinRep` (Layer 1.1's
`character (dual ρ) g`, Layer 5's `completedArtinLFunction (dual ρ)`, Layer 6.2's `ρ ≅ dual ρ`), so
Layer 1.4 asserts an `ArtinRep F (Module.Dual ℂ V)`.

What I checked myself.

- The pinned Tau Ceti declaration `TauCeti.ArtinRep` (`TauCeti/NumberTheory/ArtinRepresentation/Basic.lean`)
  has the same signature as the pin in `Suggested.lean`: the carrier space must carry
  `NormedAddCommGroup` and `NormedSpace ℂ` instances.
- `Module.Dual ℂ V` is the space of algebraic linear maps `V →ₗ[ℂ] ℂ`. A search of the pinned Mathlib
  and the pinned Tau Ceti for an instance of `Norm`, `SeminormedAddCommGroup`, `NormedAddCommGroup` or
  `TopologicalSpace` on `Module.Dual …` or on a type of linear maps `… →ₗ[…] …` finds none. (I did not
  elaborate a test file; the brief gives no Lean command. The conclusion rests on the source search
  and on the fact that Mathlib puts the operator norm on `V →L[ℂ] ℂ` only.) So
  `ArtinRep F (Module.Dual ℂ V)` has no instances to elaborate against, and the anchor names a space
  that cannot be the carrier of an Artin representation as the roadmap defines one.
- Mathlib's `StrongDual ℂ V` (`Mathlib/Topology/Algebra/Module/ContinuousLinearMap/Basic.lean`) is the
  abbreviation for `V →L[ℂ] ℂ`, which carries the operator norm; and
  `LinearMap.toContinuousLinearMap : (E →ₗ[𝕜] F') ≃ₗ[𝕜] E →L[𝕜] F'`
  (`Mathlib/Topology/Algebra/Module/FiniteDimension.lean`) identifies it linearly with
  `Module.Dual ℂ V` in finite dimension. The mathematics of the item (action `f ↦ f ∘ ρ(g⁻¹)`,
  character `χ(g⁻¹) = conj χ(g)`, `det (dual ρ) = (det ρ)⁻¹`) is unaffected: only the named carrier
  type is wrong.
- This is not a convention the roadmap may choose: the roadmap's own carrier convention excludes
  the type it names, and the conventions table explicitly declines a second carrier. The Dual row of
  that table ("`Representation.dual` made continuous") is consistent with the corrected reading but
  does not say on which normed space.

What I take from the reporter, read as data. The merged commit `0c6489f` of Tau Ceti (newer than the
pin, read in the patch) defines `TauCeti.ArtinRep.dual (ρ : ArtinRep F V) : ArtinRep F (StrongDual ℂ V)`
in `TauCeti/NumberTheory/ArtinRepresentation/Operations.lean`, with `dual_apply`, `character_dual_apply`,
`character_dual_apply_eq_conj` and `det_dual`; its proof of `det_dual` transports along
`LinearMap.toContinuousLinearMap` to `Module.Dual ℂ V`. This agrees with the correction below; the
verdict does not depend on it.

Adjacent, not part of this report and not decided here: the same sentence puts `tprod ρ ρ'` on
`V ⊗ V'`. Pinned Mathlib's only `NormedAddCommGroup (E ⊗[𝕜] F)` instance
(`Mathlib/Analysis/InnerProductSpace/TensorProduct.lean`) is for inner product spaces, so for general
normed `V`, `V'` the tensor-product carrier has the same defect, as do the symmetric and exterior
square and `⋀^{dim V}` carriers. The person correcting Layer 1.4 may want to settle these in the same
pull request.

## Correction

Layer 1.4 of `TauCetiRoadmap/ArtinRepresentations/README.md`, the dual item: the contragredient
`dual ρ` is an Artin representation on the continuous dual `StrongDual ℂ V` (that is, `V →L[ℂ] ℂ`
with the operator norm), with `g` acting by `f ↦ f ∘ ρ(g⁻¹)` and character
`g ↦ χ(g⁻¹) = conj χ(g)`. Since `V` is finite-dimensional, `LinearMap.toContinuousLinearMap`
identifies `StrongDual ℂ V` with `Module.Dual ℂ V`, and under this identification the underlying
algebraic representation of `dual ρ` is Mathlib's `Representation.dual` of the underlying
representation of `ρ`; this comparison is what lets `char_dual` and the determinant formula
`det (dual ρ) = (det ρ)⁻¹` be consumed.

Items changed:

- Layer 1.4, first paragraph: replace "on `Module.Dual ℂ V`" by the continuous dual
  `StrongDual ℂ V`, and add the comparison with `Representation.dual` on `Module.Dual ℂ V` through
  `LinearMap.toContinuousLinearMap`.
- Layer 1.4, supporting-API bullet on dual vectors: read "dual vector" as a continuous functional
  (all functionals are continuous in finite dimension); no change of content.
- Conventions table, Dual row: state that "`Representation.dual` made continuous" lives on
  `StrongDual ℂ V`.
- `TauCetiRoadmap/ArtinRepresentations/Suggested.lean`: no change; it states no dual.
