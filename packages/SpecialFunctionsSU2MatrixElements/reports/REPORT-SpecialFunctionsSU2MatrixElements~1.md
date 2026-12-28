Triage (claude) of REPORT-SpecialFunctionsSU2MatrixElements~1 at ece7efb
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/SpecialFunctionsSU2MatrixElements/Suggested.lean` (unchanged
between the reporter's `7f6a4fa754f3` and `ece7efb`; only `PROGRESS.md`, `STATUS.md` and
`metadata.toml` of the folder differ) defines in §1.2 its own
`pauliRotation (g : SU2) : Matrix (Fin 3) (Fin 3) ℝ`, described in its docstring, in the module
docstring and in the README (Layer 1 conventions; Exact supplier contracts) as "a local copy of
`TauCeti.pauliRotation` … with the same formula". The §6.1 prototypes `orbitPoint` (the anchor) and
`sphericalHarmonic_rotation` apply this local copy to `g : SU2` and to `g⁻¹`.

What I checked myself, in the pinned Tau Ceti.

- `TauCeti.pauliRotation` (`TauCeti/RepresentationTheory/SU2/Adjoint.lean`) is on the pin and takes
  `U : Matrix.unitaryGroup (Fin 2) ℂ` (the `variable (U V : Matrix.unitaryGroup (Fin 2) ℂ)` of that
  file), not `g : SU2`. It is `LinearMap.toMatrix'` of `pauliCoord ∘ (U * ·) ∘ (· * star U) ∘ pauli`.
- `TauCeti.SU2.toSO3 : SU2 →* specialOrthogonalGroup (Fin 3) ℝ` is on the pin, and
  `TauCeti.SU2.coe_toSO3` states, by `rfl`, that its matrix is
  `pauliRotation (Submonoid.inclusion specialUnitaryGroup_le_unitaryGroup g)`.
- The local copy is the same matrix as the upstream one at the inclusion of `g`: with
  `TauCeti.pauli x = !![x 2, x 0 - x 1 * I; x 0 + x 1 * I, -x 2]` and
  `TauCeti.pauliCoord A = ![(A 1 0).re, (A 1 0).im, (A 0 0).re]`
  (`TauCeti/LinearAlgebra/Matrix/Pauli.lean`), entry `(a, b)` of `toMatrix'` is coordinate `a` of the
  image of `Pi.single b 1`, which is the body of the local definition term for term. So the
  mathematics of the anchor is right: nothing in §6.1 is false.
- The defect is the signature. The local copy shares the name of a pinned Tau Ceti declaration but
  has another domain, so `pauliRotation g` with `g : SU2` cannot be stated in Tau Ceti under that
  name without a second definition of the same matrix. A prototype of `Suggested.lean` is meant to
  be met against the pinned Tau Ceti with only the simple definitions it needs; this definition is
  not needed, since the object is already pinned upstream (the module docstring names
  `TauCeti.pauliRotation` and `TauCeti.SU2.toSO3` and says they are "named here, not `#check`ed").
- The same mismatch has already been absorbed once upstream: the pinned
  `TauCeti.SU2.exists_unitaryModel_eq_comp_pauliRotation`
  (`TauCeti/RepresentationTheory/SU2/MatrixElement/Basic.lean`) is stated with
  `pauliRotation (Submonoid.inclusion specialUnitaryGroup_le_unitaryGroup g)`, where the roadmap's
  prototype of §3.1 has `pauliRotation g`.

What I take from the reporter (the body of TauCeti pull request 62654, read as data; its
declarations are newer than the pin and I did not elaborate them): `TauCeti.SU2.orbitPoint` and
`TauCeti.SU2.sphericalHarmonic_rotation` are stated with `(toSO3 g : Matrix (Fin 3) (Fin 3) ℝ)`, and
the north pole is written `Pi.single 2 1` in place of `![0, 0, 1]`. The reporter's wording "do not
typecheck on main" is accurate only for the statements transplanted to Tau Ceti; inside
`Suggested.lean` they typecheck against the local copy.

Not checked: no Lean was elaborated for this triage (the brief gives no Lean command), so the
corrected prototypes below are not compiled.

Scope beyond the anchor. `Suggested.lean` has 16 lines mentioning `pauliRotation`; besides the two
reported prototypes, `pauliRotation_euler` (§1.2), `map_pauliRotation_haarProb` (§1.3) and
`exists_unitaryModel_eq_comp_pauliRotation` (§3.1) apply the local copy to an `SU2` argument and
carry the same defect. No pinned Tau Ceti declaration named `pauliRotation_euler` or
`map_pauliRotation_haarProb` exists yet.

## Correction

Kind: the pin is true but cannot be met verbatim; the correction replaces a duplicated definition
by the pinned one and restates the prototypes that use it. No completed item is deleted.

- `TauCetiRoadmap/SpecialFunctionsSU2MatrixElements/Suggested.lean`, §1.2: drop the local
  `pauliRotation` and import `TauCeti.RepresentationTheory.SU2.Adjoint`; the rotation attached to
  `g : SU2` is `(TauCeti.SU2.toSO3 g : Matrix (Fin 3) (Fin 3) ℝ)`, equivalently
  `TauCeti.pauliRotation (Submonoid.inclusion specialUnitaryGroup_le_unitaryGroup g)`
  (`TauCeti.SU2.coe_toSO3`).
- Same file, §6.1: `orbitPoint g` is `WithLp.toLp 2` of that matrix applied to the north pole
  (`![0, 0, 1]`, or `Pi.single 2 1` as in the pinned `TauCeti.pauliRotation_mulVec_single_two`), and
  `sphericalHarmonic_rotation` has the matrix of `toSO3 g⁻¹` on its left side; hypotheses and right
  sides are unchanged.
- Same file, §1.2, §1.3 and §3.1: restate `pauliRotation_euler`, `map_pauliRotation_haarProb` and
  `exists_unitaryModel_eq_comp_pauliRotation` with the same replacement; for the last, the pinned
  Tau Ceti statement is the form to copy.
- Same file, module docstring: `jacobi` remains the only local copy; the sentence on `pauliRotation`
  and "named here, not `#check`ed" for `TauCeti.pauliRotation` and `TauCeti.SU2.toSO3` no longer
  applies.
- `TauCetiRoadmap/SpecialFunctionsSU2MatrixElements/README.md`: Layer 1 conventions ("Rotations"),
  the §1.2 item "The double cover (`pauliRotation`)" and the Exact supplier contracts entry on the
  double cover say that `pauliRotation` is a local copy; they should say that the rotation of
  `g ∈ SU(2)` is the matrix of `TauCeti.SU2.toSO3 g`. The Checks of §1.2 and §6.1 and the §6.1 item
  "Points of the sphere" keep their content with `pauliRotation g` read as that matrix.
