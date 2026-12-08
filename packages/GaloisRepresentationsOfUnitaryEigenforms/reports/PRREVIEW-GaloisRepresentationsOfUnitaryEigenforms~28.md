# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3533 at 73cfb5f)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `0773b4c` (0 lines), so this round read the pull request's title and the quoted part of its description against the head. Every sentence of that part that concerns this roadmap agrees with the head (the definition of 5.1, the Kummer-character definition and presentation of 8.4, the derivation in 10.4, the suppliers the Selmer sections add, the count of 25 roadmaps). No finding, no small correction, one format note carried over, and one question for the author about the part of the description that was not available; three facts are listed for the human reviewers.

## N01 — 8.4 reads `TauCeti.inertiaKummerCharacter` "for the local field `E_w` with algebraic closure `ℚ̄_p`", but the declaration takes values in `AlgebraicClosure K`

Carried over (8.4, lines 1627–1628). The declaration is `inertiaSubgroup K →* rootsOfUnity m (AlgebraicClosure K)` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean`). A clause saying that the value is transported along an `E_w`-isomorphism `ℚ̄_p ≅ AlgebraicClosure E_w`, on which it does not depend (it is `σ(α)/α`), would tell an implementer what to formalise.

## Questions for the author

- Does the description say, in "Selmer groups of cohomology classes in five roadmaps" or "The six further changes of the reviewers' list", that in this roadmap Layer 9, 9.2 and 10.7 are retitled under their numbers and that section 10.8 of main no longer exists (its content stands in 5.1), and does it state an order against #4629 and #4656, whose heads conflict with this one in this README? The description was available only up to the paragraph on SecondMomentsOfPoincareSeries, and that part states neither; if the rest does not either, one sentence for each would be right.

## Previous findings

- none: the previous report (of `0773b4c`) had no finding (no R01).
- Its N01 — not repaired: "(`TauCeti.inertiaKummerCharacter`, for the local field `E_w` with algebraic closure `ℚ̄_p`)" (8.4, lines 1627–1628); written again above as N01.
- Its question on the order with #4629 and #4656: still open, asked again above.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result | Change |
|---|---|---|---|---|
| 8.4, tame exponent through `κ_A` and the presentation `κ_A(s) = s(z)/z` (the description's sentence on CongruencesOfTwistedThetaLifts 1.2 (3) cites it) | `z′ = ζz`, `ζ^m = 1`; `π′ = uπ`; `m = q_w^h − 1`; level `h!` | `s(ζ) = ζ` on `I_A` since `p ∤ m`, so `s(z′)/z′ = s(z)/z`; `u^{1/m}` unramified, fixed; `m ≡ −1 mod p`; `T∘φ` injective on `μ_m`, `κ_A` onto `μ_m` | well defined, a homomorphism, exponent `1` attained; definition and presentation agree | none (N01 on wording) |
| 5.1, definition by finite quotients (the description: "standard objects from the outset") | `ℤ`, `𝔽_p⟦t⟧`, finite `R` | `ℤ → lim ℤ/M` not onto; `𝔽_p⟦t⟧/p` infinite; `R/cR = R` for characteristic `c` | README examples (lines 798–809) as stated; ultrafilter form is 5.1 (a), not the definition | none |
| Description, "now covers the 25 roadmaps of the family" | folders under `TauCetiRoadmap/ShortGRH/` | 30 entries, 5 files, 25 folders | agrees | none |
| Description, 10.4 listed among derivations stated in a comparison layer | README at the head | 10.4 stands in Layer 10 with *Origin* "not part of the formal proof"; no section of Layers 1–9 lists it under *Needs* for a statement | agrees | none |
| Description, suppliers the Selmer sections add | roadmap names at the merge base and at the head | new at the head: ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems, ProfiniteCohomology (9.2, 9.3, 10.7), PadicLocalLanglandsForGL2Qp (8.4, *In standard terms* only) | the three are named in the description; the fourth creates no dependency | none |

The rows of the previous review for the untouched statements stand as in that review, of `0773b4c`.

- Folder against `0773b4c`: empty diff (0 insertions, 0 deletions); nothing outside `TauCetiRoadmap/ShortGRH/` is changed by the pull request.
- Source locators checked against a text: none new (no changed passage); the seeded sample falls in no changed passage.
- Library declarations opened at the pin (3): `TauCeti.inertiaKummerCharacter`, `TauCeti.coe_inertiaKummerCharacter_apply`, `TauCeti.inertiaKummerCharacter_eq_of_isUniformizer` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean`).
- Cross-roadmap citations resolved: none new; the supplier list of the README was compared by roadmap name with the merge base (four names added, above).
- Record against the merge base: 10 layers, none removed; Layer 9, 9.2 and 10.7 retitled under their numbers and 10.8 absent, each under a decision of the human reviewers; no roadmap in the tree cites §10.8.
- Automatic checks: all passed. Dependency check: `depcheck: 47 roadmaps, 210 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing (its docstring says why), so no `#check` comparison and no one-tactic probe apply.
- Overlap check: read BaseChangeAndGaloisRepresentationsForUnitaryGroups, CongruencesOfTwistedThetaLifts, SelmerIwasawaCohomology; nothing shared (as in the previous review; the folder is unchanged). No cited id is dropped by an open pull request; #4629 and #4656 conflict with this head in this README.

Source independence: changed passages only; none changed, so 0 passages compared; largest share `[ShortProof]`, most of the locators; arrangement not compared: no layer added, removed or reordered.

Research link: Layers 6–8 adapt Chenevier–Harris (2013), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014) to definite unitary groups; Layer 9 fixes Selmer groups in the sense of Mazur–Rubin and Nekovář's Selmer complexes for Ribet's method (README *Origin* lines and SelmerIwasawaCohomology §§2.9, 2.21; README and that roadmap).

## Not verifiable

- The description beyond the part quoted to this review (it is cut inside the paragraph on SecondMomentsOfPoincareSeries): whether it reports the removal of 10.8, the retitled Layer 9, 9.2 and 10.7, or an order with #4629 and #4656, was not read.
- "It stays a draft": the state of the pull request was not available to this review.
- 10.7 (g), the signs of the local components of a cocycle of the Selmer complex, and the weight convention of 6.4: as in the previous review, not recomputed.

## Source issues

- none

## For the human reviewers

- Decisions applied: 9.2, 9.3 state Selmer groups of classes under their numbers, the component at `2` is `H¹` of the Selmer complex strict at the real place, and no duality is used; cocycles remain only in *Method* paragraphs, routes and 10.7.
- Decision applied: 5.1 defines `ℤ`-adically profinite rings by the finite quotients and proves the ultrafilter criterion as 5.1 (a). Section 10.8 of main is therefore absent at the head (README, end of Layer 10); nothing cites it.
- Scope, unchanged: the route is `[ShortProof]`, a machine-checked proof cited by source path, not a refereed publication; it was not read again this round.
