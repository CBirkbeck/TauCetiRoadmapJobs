Triage (claude) of REPORT-FiniteDifferenceStabilityAndMethodOfLines~1 at 8279169
Verdict: confirmed

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/FiniteDifferenceStabilityAndMethodOfLines/Suggested.lean`
(section `Pseudospectra`, lines 230–235) the definition reads
`def pseudospectrum (T : E →L[ℂ] E) (ε : ℝ) : Set ℂ := {z | ∃ v : E, ‖v‖ = 1 ∧ ‖z • v - T v‖ < ε}`
under `variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]` only. The line
`variable [FiniteDimensional ℂ E]` comes *after* the definition (line 237), so the pinned definition is
a definition for every complex normed space, and its docstring ("The open `ε`-pseudospectrum of `T`")
carries no dimension restriction. Every theorem that uses it (2.1–2.3 and the matrix statements) is
stated for finite-dimensional `E` or for matrices. The folder is unchanged between the commit the
reporter read and main except for `STATUS.md` and `metadata.toml`, so the anchor is current.

**The definition is not the pseudospectrum in infinite dimension (checked by hand).** Let `S` be the
unilateral right shift on `ℓ²(ℕ, ℂ)`. `S` is an isometry, so for every unit `v`,
`‖0 • v - S v‖ = ‖S v‖ = 1`; hence `0` is not in the pinned `pseudospectrum S ε` for any `ε ≤ 1`.
But `S` is not surjective (`e₀` is not in its range), so `0 ∈ spectrum ℂ S`, and `0` is in the
spectrum of `S + Δ` with `Δ = 0`, `‖Δ‖ = 0 < ε`. With the roadmap's own conventions (README
"Resolvents": a spectral point is added as a disjunct; [TE, (2.1) with the convention (2.2)] as cited
in README §2.1) the `ε`-pseudospectrum contains the spectrum for every `ε > 0`. So for `S` and
`0 < ε ≤ 1` the pinned set omits a point that the perturbation description
(`mem_pseudospectrum_iff_exists_mem_spectrum_add`) and the resolvent description
(`mem_pseudospectrum_iff_resolvent`) both include: the pinned set is the `ε`-thickened approximate
point spectrum, and the three descriptions of §2.1 agree with it only because of the
finite-dimensionality hypothesis on the theorems, which the definition itself does not carry.

**The corrected body agrees with the pin on the roadmap's scope (checked by hand).** For
`{z | 0 < ε ∧ z ∈ spectrum ℂ T ∨ ∃ v, ‖v‖ = 1 ∧ ‖z • v - T v‖ < ε}` and `E` finite-dimensional:
if `ε > 0` and `z ∈ spectrum ℂ T`, then `z` is an eigenvalue, and a unit eigenvector has residual
`0 < ε`, so the first disjunct is contained in the second; if `ε ≤ 0` the first disjunct is empty
(and so is the second). On the zero space both the spectrum and the set of unit vectors are empty.
So every pinned theorem of Layer 2, the checks of README §2.1–2.3 (`ε = 0` gives the empty set, the
zero space gives the empty set) and the Layer 5 consumers keep their meaning.

**The declaration named by the report (read in the merge commit, as data).** Commit `fd845d8` of
`TauCetiProject/TauCeti` (pull request 60055) changes
`TauCeti/Analysis/Normed/Operator/Pseudospectrum/Basic.lean`: `ContinuousLinearMap.pseudospectrum`
goes from the pinned body to
`{z | 0 < ε ∧ z ∈ spectrum 𝕜 T ∨ ∃ v : E, ‖v‖ = 1 ∧ ‖z • v - T v‖ < ε}`, with a docstring naming
`pseudospectrum_eq_setOf_exists_norm_eq_one` for the finite-dimensional agreement. I read the diff of
the definition; I did not elaborate the commit. The Tau Ceti pinned by the roadmap repository has no
`pseudospectrum` declaration, so nothing pinned conflicts.

**Taken from the reporter, not checked.** The locator "Bögli–Siegl, arXiv:1408.3431, eq. (1)" was not
opened; the verdict does not rest on it (the counterexample and the roadmap's own cited convention
[TE, (2.1)–(2.2)] decide it).

**Why this is not a permitted choice.** The roadmap restricts its *theorems* to finite dimension, which
it may do; but it pins a *definition* under the name `pseudospectrum` for all normed spaces, and a
general library must give that name the object of the literature. The defect is in generality of
the definition only: no pinned theorem is false.

## Correction

Layer 2, item 2.1 (definition), in two files; no theorem changes and nothing is deleted.

- `TauCetiRoadmap/FiniteDifferenceStabilityAndMethodOfLines/Suggested.lean`, `def pseudospectrum`:
  the body should be
  `{z | 0 < ε ∧ z ∈ spectrum ℂ T ∨ ∃ v : E, ‖v‖ = 1 ∧ ‖z • v - T v‖ < ε}`,
  with the docstring saying: for `ε > 0`, the spectrum of `T` together with the points `z` having a
  unit vector `v` of residual `‖z v - T v‖ < ε`; empty for `ε ≤ 0`; in finite dimension the
  spectrum is already inside the residual set. The statements of
  `mem_pseudospectrum_iff_exists_mem_spectrum_add`, `mem_pseudospectrum_iff_resolvent`,
  `iUnion_ball_subset_pseudospectrum`, `pseudospectrum_nonempty_isOpen_isBounded`,
  `connectedComponentIn_pseudospectrum`, `mem_pseudospectrum_toEuclideanCLM_iff`,
  `pseudospectrum_subset_iUnion_ball_conditionNumber` and
  `pseudospectrum_eq_iUnion_ball_iff_isStarNormal` stay as written (the file needs `spectrum` in
  scope at the definition, which it already uses in the next theorem).
- `TauCetiRoadmap/FiniteDifferenceStabilityAndMethodOfLines/README.md`, §2.1, opening sentence:
  `pseudospectrum T ε` is, for `ε > 0`, the spectrum of `T` together with the set of `z` with a unit
  vector `v` such that `‖z v − T v‖ < ε`, and is empty for `ε ≤ 0`; on a finite-dimensional space the
  spectrum lies in the residual set, so this is the residual definition [TE, (2.6), p. 16]. A check
  may be added to §2.1: the right shift on `ℓ²(ℕ)` has `‖S v‖ = 1` for every unit `v` and `0` in its
  spectrum, which is why the spectrum is a disjunct of the definition and not only of the resolvent
  description. The existing checks (zero space, `ε = 0`) remain true as stated.
