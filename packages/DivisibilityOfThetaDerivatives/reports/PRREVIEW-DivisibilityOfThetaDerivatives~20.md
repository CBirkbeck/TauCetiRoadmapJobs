# Review of DivisibilityOfThetaDerivatives (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 274 changed lines since `c5393aa`. Every changed passage was read against the sections it now cites at this head (ThetaFunctionsAndUnitsOfCMLattices §§1.4, 3.2, 3.6, 4.3, 6.4; IntegralRepresentationsOfGeneralLinearGroups §§1.1, 1.2, 1.3; IdelicReciprocityCountsAndCyclotomicClassGroups §7.2), the numbers at a prime of 2.1, the Frobenius element of 1.2 (f) and the frame-operator readings of 2.5 and 4.1 were recomputed, and the library declarations were opened at the pins. There is no finding and no small correction; three format notes, none blocking. For the humans: the reviewers' decision on the elliptic formal group was applied, four published sources could not be read, and the main reference is an unrefereed Lean repository.

## N01 — The library declarations named on *Needs:* lines are not listed under the supplier contracts

1.2 names Mathlib `IsArithFrobAt`, 2.5 and 4.1 name Tau Ceti `TauCeti.frameOperator`, and 6.1 names four Tau Ceti formal-group declarations. `## Exact supplier contracts` has the subsections "From OneSidedPrimeSumBoundsAndAdmissibleData" and "From other roadmaps" only; a `From Mathlib` and a `From Tau Ceti` subsection would collect the library interface in one place. (Carried from the previous review.)

## N02 — The description and the README name the Frobenius predicate differently

The description writes "Mathlib `AlgHom.IsArithFrobAt`"; 1.2 (f) and its *Needs:* line write `IsArithFrobAt`. Both exist in Mathlib's `RingTheory/Frobenius.lean`; the root-namespace form, for an element of a group acting on the ring, is the one that fits "an element of `Gal(E/ℚ)`". One name in both places would spare a reader the comparison. (Carried from the previous review.)

## N03 — The *Needs:* line of 6.1 keeps a declaration that 6.1 no longer names, and (a) does not say over which ring the factorial identity is applied

The *Needs:* line of 6.1 lists Tau Ceti `FormalGroup.derivative_subst_exp`, but since the route of (a) now takes "substitution of `y` carries the invariant derivation to `d/dz`" from ThetaFunctionsAndUnitsOfCMLattices §1.4 (g), no sentence of 6.1 uses it by name. And `FormalGroup.constantCoeff_iterate_invariantDerivation` is stated under `[Algebra ℚ R]`, so it applies to `F_y` over `ℂ_p`, not over `𝒪`; (a) introduces `F_y` as "a Mathlib `FormalGroup` over `𝒪`" and cites the identity without saying that it is applied over `ℂ_p`. Either drop the first name from the line or say where it enters, and add "over `ℂ_p`" at the second.

## Questions for the author

- The *Origin:* line of 6.1 calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981) named in 5.2". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of a rate stated in that paper, and at which statement and page? No legal copy of Katz (1981) could be read, so the attribution is unchecked.
- Does the description say that 3.4 no longer cites IntegralWeylModulesOfGeneralLinearGroups §0.1 (the standard bideterminant basis is now taken from IntegralRepresentationsOfGeneralLinearGroups §1.2 (d), (f), over every commutative ring), and that 2.1 and 6.1 now take the formal group law of `y`, its exponential and its invariant derivation from ThetaFunctionsAndUnitsOfCMLattices §1.4 (g) and §3.2 (c) in place of its §6.4? The paragraph of the description on this roadmap names 1.2 (f), 2.5, 4.1 and the Tau Ceti names of 6.1 only; the description as it reached this review is cut before its section on the six further changes, so the rest could not be read.

## Previous findings

- The previous review (of `803f4cc`) had no finding and no small correction.
- Its format notes N01 and N02 are not taken up; kept as N01 and N02. Its question on Katz (1981) is asked again.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1, numbers at a prime: `π_p`, `v(π_p)`, `q_p`, `ρ_p`, `γ_p` as invariants of `K_𝔭` | `p` split, inert, `p = d` | `e = 1, 1, 2` so `v(π_p) = 1, 1, 1/2`; residue cardinality `p, p², p`; roots of `π_pX + X^{q_p}`: `X^{q_p−1} = −π_p`, valuation `1/(p−1), 1/(p²−1), 1/(2p−2)`; `γ_p = 0, p/(p²−1), 1/(2p−2)` | agrees with the three listed values | none |
| 2.1: `γ_p = v(π_p)·Σ_{e∈I_p} p^{−e}` | inert (odd `e ≥ 1`); `p = d` (all `e ≥ 1`); split (empty) | `p^{−1}/(1 − p^{−2}) = p/(p²−1)`; `½·1/(p−1)`; `0` | agrees | none |
| 2.1: "the sigma function of the literature is `σ_W`, which equals `σ` only when `s₂ = 0`" | `σ = σ_W·exp(−s₂z²/2)` | coefficient of `z³`: `σ − σ_W = −s₂z³/2 + …` | equal iff `s₂ = 0` | none |
| 1.2 (f): `Fr_p = (u(χ_K(p)p), χ_K(p))` is the arithmetic Frobenius at `w`, the only such element | `p` split: `(u(p), 1)`; inert: `(u(−p), −1)` | split: `ζ ↦ ζ^p`, `(√−d)^p = (−d)^{(p−1)/2}√−d ≡ √−d`; inert: `ζ ↦ conj(ζ^{−p}) = ζ^p`, `√−d ↦ −√−d ≡ (√−d)^p`; `p` odd since `5040 ∣ q₁` | acts as `y ↦ y^p` on the generators `ζ`, `β_K`; unique as `p` is unramified (1.2 (b)) | none |
| 1.2: `Φ × {±1} ≅ Gal(E/ℚ)` | orders; complex conjugation | `#Φ = φ(q₁) = [E:K]` (supplier §2.2, `q₁` prime to `d`), index `2`; conjugation moves `√−d`, so is not over `K` | injective product map of equal orders into an abelian group | none |
| 2.5: resolution of the identity ⇔ frame operator `= id` | `n = 1`, one place: `u = 1`; `u = 1 + i` | `u†z = conj(u)z = ⟪u, z⟫`; `Σ⟪u,z⟫u`: `z`; `2z ≠ z` | both readings agree, positive and negative | none |
| 4.1: tight frame of length `M` ⇔ frame operator `= M·id` | general: `(Sx)_σ = Σ_τ(Σ_i m_iσ(w_i)conj τ(w_i))x_τ`; one place `w = 1 + i` | `M·x_σ`; `M = 2` | agrees | none |
| 6.1 (a): invariant derivation `(∂F_y/∂Y₀)(0, Y)·d/dY` is `d/dz` | supplier's expansion `Ê^y_C = Z₀ + Z₁ − a₁Z₀Z₁ + 3(Z₀⁴Z₁ + Z₀Z₁⁴) + …`; `y′ = 1 + 3x² − a₁y`, `x = y² + …` | `∂/∂Z₀` at `0`: `1 − a₁Z + 3Z⁴ + …`; `1 + 3𝔵_C(Z)² − a₁Z = 1 − a₁Z + 3Z⁴ + …` | agree to the order computed; statement is the supplier's §1.4 (g) | none |
| 6.1 (a): `h^{(n)}(0) = n!·coeff_n(h)` by the Tau Ceti identity | declaration opened | `constantCoeff (D^[n] g) = n! · coeff n (g ∘ exp)`, under `[Algebra ℚ R]` | applies over `ℂ_p` (N03) | none |
| 6.1 (c): heights one and two, ordinary and supersingular | supplier §4.3 (h), §6.4 (d) read | `o(p) = p` split, `p²` otherwise; supersingular exactly when `p` does not split | as cited | none |
| 3.4 *Needs:* the standard bideterminants times determinant powers are a basis over every commutative ring | supplier §1.1 (d), (f), §1.2 (d), (f), §1.3 (a) read | §1.2 (d): `b_i·∏det(y_τ)^{e_τ}` an `R`-basis of the semi-invariants for every `R`; (f): semistandard family qualifies; §1.1 (f): `b′_i(zy) = Σ_j S_κ(z)_{ij} b_j(y) ∏det(y_τ)^{d_τ}` | as cited; covers the residue field of `𝒪` | none |
| 1.4 (c): the value `−1` at uniformisers of places `w = w̄` is a consequence | IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 (b) read | "`υ(ι_w(ϖ)) = −1` for every uniformiser at a finite place `w = w̄`" for a splitting character | as cited | none |
| Record of `main`: layers and items | README at `c5393aa` against the head | 6 layers, 0 removed, retitled or added; headings 0 removed; 6.1 (a), (b), (c) keep every clause of `main` (commutativity, uniqueness, exponential, logarithm, `dz`, ring of functions, `d/dz`, `n!·coeff_n`), (c) gains the heights | kept | none |

- Folder against the merge base: 274 lines, README only; `Suggested.lean` identical to the base. Since `803f4cc`: 179 lines, in the overview, 2.1, the *Needs:* line of 3.4, the introduction of Layer 6, 6.1, the scope lists and the contracts from other roadmaps.
- Cross-roadmap citations resolved at this head (17 places): ThetaFunctionsAndUnitsOfCMLattices §1.4 with (g), §3.2 (a), (b), (c), §3.6, §4.3 (f), (g), (h), §6.1, §6.2, §6.4 (a), (d), §6.5, §6.6; IntegralRepresentationsOfGeneralLinearGroups §1.1 (d), (f), §1.2 (d), (f), §1.3 (a); IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 (b); OneSidedPrimeSumBoundsAndAdmissibleData §2.2. TaylorBoundsAndDepthsOnHeightTwoFormalGroups, ThetaKernelsForUnitaryDualPairs and ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties are on `main`; the citation tool lists no cross-roadmap citation as unresolved.
- Library declarations opened at the pins (9): Mathlib `IsArithFrobAt`, `AlgHom.IsArithFrobAt` (`RingTheory/Frobenius.lean`), `FormalGroup` (`RingTheory/FormalGroup/Basic.lean`); Tau Ceti `TauCeti.frameOperator`, `TauCeti.frameOperator_apply` (`Analysis/InnerProductSpace/Frame.lean`); `FormalGroup.derivative_subst_exp`, `FormalGroup.constantCoeff_iterate_invariantDerivation` (`RingTheory/FormalGroup/Exponential/Basic.lean`); `FormalGroup.invariantDerivation` (`RingTheory/FormalGroup/Logarithm/Basic.lean`); `WeierstrassCurve.formalGroup` (`AlgebraicGeometry/EllipticCurve/FormalGroup/Basic.lean`).
- Source locators checked: none. The seeded sample falls in untouched text except 1.2, whose only published locator (Neukirch (1999), Chapter I §9) could not be read; no source text is recorded for this roadmap.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no upward or cyclic line. The head drops the citation of IntegralWeylModulesOfGeneralLinearGroups §0.1 and adds no roadmap as a supplier.
- Automatic checks: all pass. Elaboration of `Suggested.lean` with `lake env lean`: no message. The file has the single import `Mathlib` and no declaration, so there is no signature to compare and nothing for the one-tactic probe; its docstring names the three headlines (3.3; 4.10 and 4.11; 5.6) as not stated and why, unchanged from `main`.
- Changes outside the folder: none outside `TauCetiRoadmap/ShortGRH/`; the other changed files are in the 24 sibling folders and the family index, which the pull request owns.
- The pull request's text: its paragraph on this roadmap (1.2 (f), the frame operator in 2.5 and 4.1, the Tau Ceti names of 6.1) is true of this head; the summary sentence that the elliptic formal group in its theta parameter is identified where it is introduced is true of 2.1. The description as quoted is cut before its later sections (second question above).

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (owns the formal group law `Ê^y_C` of the curve in the parameter `y`, its exponential, its invariant derivation, `𝒪[[y]]` and `T`, §§1.4, 3.2, 3.6, 4.3; this roadmap lists them under "Not owned here" and keeps the rate `γ_p`), WeilRepresentationsOnBanachSpacesOfData (owns the Banach space of data and the integrated action, cited by 4.1 and 4.4), the family index ShortGRH (owns nothing), SiegelWeilAndRallisFormulasOnUnitaryGroups (owns nothing stated here); nothing shared. No open pull request other than this one changes the roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources, because no source text could be read (the changed passages cite sibling roadmaps and library declarations, and the published texts near them, Neukirch (1999) and Katz (1981), have no legal copy). Largest share of locators: [ShortProof], a Lean repository cited by file and declaration name. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the change states the route's objects through standard notions: the Frobenius element of the abelian extension `E/ℚ`, tight frames as frame operators, and the formal group law of a CM elliptic curve in a second parameter, whose invariant derivatives the README relates to Katz (1981). Rests on the README (overview, 1.2, 2.1, 6.1, References).

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy; the attribution in the *Origin:* line of 6.1 is unchecked.
- Neukirch (1999), Chapter I §9 and §10, Chapter III §2, cited by the *Origin:* lines of 1.1 and 1.2: a commercial book with no legal copy.
- Shimura (1971), Theorem 5.4, and Chowla and Selberg (1967): not readable legally.
- [ShortProof]: the declaration `New.Parameters.map_galOfPlaceInt_eq_pow_iff_eq_frobElem_pow` that 1.2 now lists was not opened; no text of the repository is recorded for this roadmap.
- The pull request's description after its paragraph on SecondMomentsOfPoincareSeries: cut in the copy this review read.

## Source issues

- none

## For the human reviewers

- Decision applied (the elliptic formal group in its theta parameter): the head hands the formal group law of `y`, its exponential and its invariant derivation to ThetaFunctionsAndUnitsOfCMLattices §§1.4, 3.2 (README, "Not owned here"); 6.1 (a)–(c) keep their statements, and nothing beyond that moved.
- Not tested: the published texts cited near the changed passages (Katz 1981; Neukirch 1999; Shimura 1971, Theorem 5.4; Chowla–Selberg 1967) could not be read legally, so their wording and locators were not compared with the text.
- Scope: every target "particular to this proof" takes [ShortProof] as its reference (README, References). It is a public Lean repository described as a formalisation of GRH, not a refereed publication. The revision adds no such target.
