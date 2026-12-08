# Review of DivisibilityOfThetaDerivatives (pull request #3533 at 73cfb5f)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `0773b4c`, and this round read the pull request's title and whole description against the folder's change from `main` and against this head. Every sentence of the description about this roadmap is true of the head; one change is left unstated, the supplier that 3.4 drops (one small correction). Three format notes are carried, none blocking. For the humans: the decision on the elliptic formal group was applied, four published sources could not be read, and the main reference is an unrefereed Lean repository.

## C01 — The description does not say that the roadmap drops IntegralWeylModulesOfGeneralLinearGroups as a supplier

A reader of the description learns what 3.4 now cites but not that a supplier of `main` is gone. On `main` the README names IntegralWeylModulesOfGeneralLinearGroups §0.1 three times (the *Needs:* line of 3.4, "Not owned here", and the contracts "From other roadmaps") for the standard bideterminant basis over an integral domain; at this head it names that roadmap nowhere, and 3.4 takes the basis over every commutative ring from IntegralRepresentationsOfGeneralLinearGroups §1.2 (d), (f). The description says only, under "Weyl and dual Weyl modules", "DivisibilityOfThetaDerivatives 3.4 takes the basis of products of minors from 1.2 (d), (f)", and its text does not contain the name of the dropped roadmap.

A clause after that sentence would do, in the form the description already uses for AuxiliaryAlgebraAndAnalysisForThetaLifts: "…, and the roadmap no longer cites IntegralWeylModulesOfGeneralLinearGroups (§0.1, the same basis over an integral domain)".

## N01 — The library declarations named on *Needs:* lines are not listed under the supplier contracts

1.2 names Mathlib `IsArithFrobAt`, 2.5 and 4.1 name Tau Ceti `TauCeti.frameOperator`, and 6.1 names four Tau Ceti formal-group declarations. `## Exact supplier contracts` has the subsections "From OneSidedPrimeSumBoundsAndAdmissibleData" and "From other roadmaps" only; a `From Mathlib` and a `From Tau Ceti` subsection would collect the library interface in one place. (Carried.)

## N02 — The description and the README name the Frobenius predicate differently

The description writes "Mathlib `AlgHom.IsArithFrobAt`"; 1.2 (f) and its *Needs:* line write `IsArithFrobAt`. Both are declared in Mathlib's `RingTheory/Frobenius.lean`; the root-namespace form, for an element of a group acting on the ring, is the one that fits "an element of `Gal(E/ℚ)`". One name in both places would spare a reader the comparison. (Carried.)

## N03 — The *Needs:* line of 6.1 keeps a declaration that 6.1 no longer names, and (a) does not say over which ring the factorial identity is applied

The *Needs:* line of 6.1 lists Tau Ceti `FormalGroup.derivative_subst_exp`, which no sentence of 6.1 uses by name; and `FormalGroup.constantCoeff_iterate_invariantDerivation` is stated under `[Algebra ℚ R]`, so it applies to `F_y` over `ℂ_p`, while (a) introduces `F_y` as "a Mathlib `FormalGroup` over `𝒪`". Either drop the first name or say where it enters, and add "over `ℂ_p`" at the second. (Carried.)

## Questions for the author

- The *Origin:* line of 6.1 calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981) named in 5.2". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of a rate stated in that paper, and at which statement and page? No legal copy of Katz (1981) could be read, so the attribution is unchecked.

## Previous findings

- The previous review (of `0773b4c`) had no finding and no small correction.
- Its format notes N01, N02 and N03 are not taken up (the folder did not change); kept under the same numbers. Its question on Katz (1981) is asked again.
- Its second question is answered by the description read in full: the description states that 3.4 takes its basis from IntegralRepresentationsOfGeneralLinearGroups §1.2 (d), (f) and that 2.1 and 6.1 use the formal group law of ThetaFunctionsAndUnitsOfCMLattices §1.4; it does not state the dropped supplier (C01).

## Verified sound

The diff since `0773b4c` changes no statement of the folder; the rows are for the statements the description cites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 (f), as the description states it: `Fr_p = (u(χ_K(p)p), χ_K(p))` is the arithmetic Frobenius of `p` in `E/ℚ` | `d = 7`; `p = 11` and `p = 13` (both prime to `5040·7`) | `p = 11`: `−7 ≡ 4 = 2²`, split, `(−7)^5 ≡ 4^5 = 1024 ≡ 1`, so `(√−7)^{11} ≡ √−7`; `p = 13`: `−7 ≡ 6`, a non-residue, `(−7)^6 ≡ 6^6 ≡ −1`, so `(√−7)^{13} ≡ −√−7` | second component `χ_K(p)` acts as `x ↦ x^p` on `√−d` in both cases | none |
| 2.5 and 4.1, as the description states them: resolutions of the identity and tight frames through the frame operator | one place: `w = (1, i)`, `m = (1, 1)`; `w = (1)`, `m = (2)`; `w = (1 + i)`, `m = (1)` | `Σ m_i w_i conj(w_i) = 2, 2, 2`: tight of length `M = 2`; a resolution of the identity only if the sum is `1`, so none of the three is | "frame operator `= M·id`" and "`= id`" tell the two notions apart | none |
| 3.4 *Needs:* a basis over every commutative ring from IntegralRepresentationsOfGeneralLinearGroups §1.2 (d), (f) | supplier at this head, §1.2 (d), (f) read | (d): `b_i·∏_τ det(y_τ)^{e_τ}`, `i ∈ B(κ)`, an `R`-basis of the semi-invariants "for every `R` and every `e`"; (f): the semistandard fillings form such a family | as the description says; covers the residue field of `𝒪`, where `main` cited an integral domain | none |
| Description, "2.1 and 6.1 use the formal group law of 1.4" | ThetaFunctionsAndUnitsOfCMLattices at this head | §1.4 is "The Weierstrass equation, the addition formula for `θ` and the formal group law", with (g); 2.1 cites its §1.4, §3.2 (c), §4.3 (g), §6.4 (a); 6.1 its §1.4 (g), §3.2 (c), §4.3 (f), (h), §6.4 (a), (d) | true of the head | none |
| Description, "6.1 names the Tau Ceti declarations…" | 6.1 (a), (c) and its *Needs:* line | `FormalGroup.invariantDerivation`, `FormalGroup.derivative_subst_exp`, `FormalGroup.constantCoeff_iterate_invariantDerivation`, `WeierstrassCurve.formalGroup`: four names, all on the *Needs:* line | true of the head | none |
| Description, "No section is renumbered… no Lean declaration is removed or restated" for this folder | README and `Suggested.lean` at `c5393aa` against the head | headings: 0 removed, 0 added; layers: 6 and 6; `Suggested.lean` identical; README 153 insertions, 121 deletions | true of the head | none |
| Supplier dropped (C01) | name counted in the README at `c5393aa`, at the head, and in the description | 3 occurrences, 0 occurrences, 0 occurrences | the drop is unstated | C01 |

The rows for the untouched statements stand as in the previous review, of `0773b4c`.

- Folder since `0773b4c`: 0 changed lines. Against the merge base: 274 lines, README only.
- The pull request's text: title and the whole description read (the Divisibility paragraph under "What changes", the two bullets that name this roadmap under "The six further changes of the reviewers' list", "What does not change", the dependency and merge-order paragraphs); 5 sentences about this roadmap checked, all true; 1 omission (C01). The SecondMomentsOfPoincareSeries sentence that cites this roadmap's §1.1 (a) for the root of unity of order `5040` agrees with 1.1.
- Sections of this roadmap's suppliers that changed since `0773b4c`: IntegralRepresentationsOfGeneralLinearGroups gains two anchor lines before 1.1 and 1.2 (ids and subjects unchanged); the changes in IdelicReciprocityCountsAndCyclotomicClassGroups and OneSidedPrimeSumBoundsAndAdmissibleData lie outside §7.2 and §§2.2, 3.2, 3.3, 4.1. The citations checked in the previous review resolve unchanged.
- Library declarations opened at the pin (2): Mathlib `IsArithFrobAt` and `AlgHom.IsArithFrobAt` (`RingTheory/Frobenius.lean`).
- Source locators checked: none; the seeded sample falls in untouched text, and no source text is recorded for this roadmap.
- Dependency check: `depcheck: 47 roadmaps, 199 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all pass. Elaboration of `Suggested.lean` with `lake env lean`: no message; the file has the single import `Mathlib` and no declaration, so there is no signature to compare and nothing for the one-tactic probe.
- Changes outside the folder: none outside `TauCetiRoadmap/ShortGRH/`; the files changed since `0773b4c` are in sibling folders and the family index, which the pull request owns.

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (owns the formal group law of the curve in the parameter `y`, its exponential, its invariant derivation, `𝒪[[y]]` and `T`; this roadmap lists them under "Not owned here" and keeps the rate `γ_p`), WeilRepresentationsOnBanachSpacesOfData (owns the Banach space of data and the integrated action, cited by 4.1 and 4.4), the family index ShortGRH (owns nothing), SiegelWeilAndRallisFormulasOnUnitaryGroups (owns nothing stated here); nothing shared. No other open pull request changes the roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change. Largest share of locators: [ShortProof], a Lean repository cited by file and declaration name. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the revision states the route's objects through standard notions: the Frobenius element of the abelian extension `E/ℚ`, tight frames as frame operators, and the formal group law of a CM elliptic curve in a second parameter, whose invariant derivatives the README relates to Katz (1981). Rests on the README (overview, 1.2, 2.1, 6.1, References).

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy; the attribution in the *Origin:* line of 6.1 is unchecked.
- Neukirch (1999), Chapter I §9 and §10, Chapter III §2, cited by the *Origin:* lines of 1.1 and 1.2: a commercial book with no legal copy.
- Shimura (1971), Theorem 5.4, and Chowla and Selberg (1967): not readable legally.
- [ShortProof]: the declaration `New.Parameters.map_galOfPlaceInt_eq_pow_iff_eq_frobElem_pow` that 1.2 lists was not opened; no text of the repository is recorded for this roadmap.

## Source issues

- none

## For the human reviewers

- Decision applied (the elliptic formal group in its theta parameter): the head hands the formal group law of `y`, its exponential and its invariant derivation to ThetaFunctionsAndUnitsOfCMLattices §§1.4, 3.2 (README, "Not owned here"); 6.1 (a)–(c) keep their statements, and nothing beyond that moved.
- Decision applied (Weyl and dual Weyl modules): 3.4 takes the basis of products of minors from IntegralRepresentationsOfGeneralLinearGroups §1.2 (d), (f) and no longer cites IntegralWeylModulesOfGeneralLinearGroups §0.1; no statement of 3.4 changed.
- Not tested: the published texts cited near the changed passages (Katz 1981; Neukirch 1999; Shimura 1971, Theorem 5.4; Chowla–Selberg 1967) could not be read legally, so their wording and locators were not compared with the text.
- Scope: every target "particular to this proof" takes [ShortProof] as its reference (README, References). It is a public Lean repository described as a formalisation of GRH, not a refereed publication. The revision adds no such target.
