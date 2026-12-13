# Review of EllipticCurveModularityPartII (pull request #5277 at e12f7ae)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `f57e67f`, and of the pull request's title and description against this head. The folder is unchanged; the title now counts 37 closed declarations, as the description and the head do, which repairs the previous small correction. Three small corrections, all in the description's paragraph on other open pull requests (the conflict with #3027 no longer exists, #4628 and #4629 together edit thirteen of the folders, #4355 has merged), and two format notes carried from the previous review; none blocking, and nothing for the human reviewers.

## C01 — The description says #3027 conflicts with this pull request in DeformationAndDerivedPatchingAlgebra; the two heads now merge without conflict

The last two sentences of the paragraph "Other open pull requests that edit these READMEs" read: "#3027 conflicts with this pull request only in DeformationAndDerivedPatchingAlgebra: it makes the correction of §3.2 and of the PurityOfBranchLocus §0.3 contract (Notes for review) in other words, so the two heads differ on exactly those two lines". A maintainer who merges #3027 second would look for a conflict and a choice of wording that are no longer there. A trial merge of this head with #3027 at `a4a420e` is clean, and the two lines (the sentence of §3.2 naming `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`, and the PurityOfBranchLocus §0.3 contract) are now word for word the same at both heads.

The two sentences would read: "#3027 makes the correction of §3.2 and of the PurityOfBranchLocus §0.3 contract in the same words as this pull request and #5289, and merges with this head without conflict."

## C02 — "#4628 and #4629 … edit twelve of them": together they edit thirteen

#4628 at `16fd4ac` changes twelve of this pull request's folders (AnticyclotomicLocalUnits, CompletedCohomologyAndLocalGlobalCompatibility, ComplexMultiplicationAndExplicitReciprocity, DeformationAndDerivedPatchingAlgebra, EllipticCurveModularityPartII, GL2ModularityLifting, LocalGaloisDeformationRings, ModularityAndLanglandsExtensions, NoncommutativeAndEquivariantIwasawa, PadicFamilies, Polylogarithms, SelmerIwasawaCohomology); #4629 at `9ca8f3b` changes those and EllipticCurveModularityTotallyReal (two lines of its README). The conflicts the paragraph names are right as they stand: #4628 in EllipticCurveModularityPartII, #4629 in ComplexMultiplicationAndExplicitReciprocity and EllipticCurveModularityPartII; #4629 merges cleanly in EllipticCurveModularityTotallyReal.

The clause would read "#4628 and #4629 (layers divided into sections) edit thirteen of them, #4628 all but EllipticCurveModularityTotallyReal".

## C03 — #4355 is listed among the open pull requests that edit PadicMeasuresIwasawaAlgebras; it has merged

"#3403, #4186, #4189, #4349, #4355 and #4396 also edit PadicMeasuresIwasawaAlgebras" names #4355 with open pull requests, but it merged on 2026-12-12 and its commit is on `main`, which this branch has not merged since. A trial merge of this head with `main` is clean in every file, so nothing follows for the roadmaps; the sentence would drop #4355 from the list and add "#4355 has merged; `main` with it merges into this head without conflict".

## N01 — Part (1) of Kato's Theorem 12.5 is on p. 221 alone

Lines 661 and 1072 of the README still cite "Theorem 12.5(1), pp. 221–222"; "p. 221" would match KatoEulerSystems §§5.1 and 5.3. Untouched text, carried from the previous review.

## N02 — §6.4 uses the connectedness criterion of ModularCurvesPartII §5.12 without listing it

"Geometrically connected over ℚ, since the determinant is surjective on their level subgroups" (§6.4) is the criterion of ModularCurvesPartII §5.12; the needs line of §6.4 (line 795) lists §§3.9, 5.15, 9.5 and 13.1–13.3 but not §5.12. Adding it would let an implementer find it. Carried from the previous review.

## Previous findings

The previous report had no finding; its remarks:

- C01 — repaired: the title reads "Close 37 declared supplier gaps, …" and the description "37 gap declarations become ordinary citations: 25 of the new units, 4 … 1 … and 7"; the head gives 37 in 8 consumer roadmaps.
- N01 — not repaired: "Theorem 12.5(1), pp. 221–222" at lines 661 and 1072; N01 above.
- N02 — not repaired: the needs line of §6.4 (line 795) lists ModularCurvesPartII §§3.9, 5.15, 9.5 and 13.1–13.3, not §5.12; N02 above.

## Verified sound

The diff since `f57e67f` changes no statement of the folder; the rows are for the two statements of the folder that the description's account of the closed declarations cites.

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.0e contract (line 1072 and its Check): plus period `L_({p})(f,1)γ⁺`, removed Euler factor `(p+1−a_p)/p` | 11a1 at p=7 (a_7=−2, L(f,1)≈0.2538); p=2 (a_2=−2); 37a1 | (7+1+2)/7=10/7, 0.2538·10/7=0.3626, README "about 0.3626"; p=2: (2+1+2)/2=5/2≠0; Hasse \|a_p\|≤2√p<p+1 so factor ≠0; 37a1: L=0 gives 0 | consistent; the law detects L(f,1)≠0, as the description says |
| §6.4 Hecke operators `T_n` on the mixed Borel/Cartan-normalizer Jacobians, by pullback along level maps and norm along the quotient by an order-ℓ subgroup, ℓ∤p | ℓ=2, ℓ=3; ℓ=p excluded | order-ℓ subgroups of E[ℓ]: ℓ+1 = 3, 4, the degree of `T_ℓ`; at ℓ=p the quotient does not preserve the level-p structure, and the README states prime-to-p only | consistent with the description's "prime-to-p Hecke operators" |

The rows for the untouched statements stand as in the previous review, of `f57e67f`.

No section of the folder changed, so no changed section cites another roadmap; the citations the description relies on were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.0e (lines 649, 661, 1072) | KatoEulerSystems §2.0 | yes, "2.0 Labelled classes at conductor m" | yes, as verified at `e299e1e` | KatoEulerSystems is unchanged in this pull request since `f57e67f` |
| §6.0e (line 663) | KatoEulerSystems §4.1 | yes, "4.1 Admissible coefficient places and the CM boundary" | yes, as verified at `e299e1e` | |
| §6.0e (lines 661, 1072) | KatoEulerSystems §§5.1, 5.3 | yes, "5.1 The rational Kato zeta morphism", "5.3 Critical interpolation of the canonical map" | yes, as verified at `e299e1e` | |

- Folder against the previous head: the diff of the folder from `f57e67f` to `e12f7ae` is empty; since `f57e67f` the pull request changed only the READMEs of ArithmeticKTheoryPartII, EllipticCurveModularityTotallyReal and GL2ModularityLifting. Against the merge base `d2ef351` the folder changes by 18 insertions and 15 deletions, one contract heading renamed, no layer or declaration removed.
- Title and description against the head (the description read at its full length from the pull request): gap tokens removed per consumer README are 2, 2, 13, 3, 3, 4, 8, 2 (ArithmeticKTheoryPartII, ArithmeticLocallySymmetricSpacesPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, EllipticCurveModularityPartII, EllipticCurveModularityTotallyReal, InertAnticyclotomicCMMainConjecture, IntegralIwasawaTheoryPartII, ModpRepresentationsOfGL2OverLocalFields): 37 in 8, split 25+4+1+7 as stated; the table of new units sums to 35 in 16 suppliers; 24 READMEs and four Lean files changed; this README holds no gap token and no "must provide" contract; the docstring of `Suggested.lean` names KatoEulerSystems §§2.0 and 5.3. The description has no summary block.
- Trial merges with this head: #4628 (`16fd4ac`) conflicts in EllipticCurveModularityPartII; #4629 (`9ca8f3b`) in ComplexMultiplicationAndExplicitReciprocity and EllipticCurveModularityPartII; #5337 (`7c3a59e`) in EllipticCurveModularityPartII and KatoEulerSystems; #3403 in SelmerIwasawaCohomology; #4856 in OrdinaryAutomorphicFormsAndModularityLifting and SmoothRepresentationsOfLocalGroups; #5289 in DeformationAndDerivedPatchingAlgebra; #3027, #5417, #5447, #4186, #4189, #4349, #4396, #2772 and `main` (`6dda161`) merge cleanly. The description states each conflict in this folder with the rebase rule; mismatches: C01–C03.
- Two adders of one id: SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856; the second to merge renumbers its addition and its citations (the description says so).
- Dependency check: `depcheck: 36 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on a bare `import Mathlib` is form only.
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else.
- Outside the folder: only the pull request's own 23 other roadmap folders. Sources: no locator added or changed and no seeded target lies in a changed passage, so none was re-read.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third list is empty); Hecke operators on the Jacobians of the mixed Borel and Cartan-normalizer curves: owner this roadmap §6.4, built on ModularCurvesPartII §§13.1–13.2; rank zero of `A_f(ℚ)`: owner this roadmap §6.0e at this head, which #5337 would move and the description says so; nothing else shared.

Source independence: changed passages only, 0 passages changed in the folder, so none compared; largest share Kato2004, about 20 of some 85 locators by a pattern count, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2)), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
