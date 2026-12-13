# Review of EllipticCurveModularityPartII (pull request #5277 at dee488e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `e12f7ae`, and of the pull request's title and description against this head. The folder is unchanged, and the title and the description now count 47 closed declarations, as the head does (12, 2, 13, 3, 3, 4, 8 and 2 in the eight consumer READMEs). Two small corrections, both in the description's paragraph on other open pull requests: #4628 has merged, so `main` now conflicts with this head in two lines of this folder's README and the paragraph still treats #4628 as open; and #4355 and #4396 have merged too. Two format notes are carried from the previous review. Nothing blocks, and nothing is left for the human reviewers.

## C01 — #4628 has merged: `main` now conflicts with this head in two lines of this README, and the description still describes #4628 as an open pull request

The paragraph "Other open pull requests that edit these READMEs" says "#4628 and #4629 (layers divided into sections) edit twelve of them" and "#4628 conflicts with it in EllipticCurveModularityPartII, and #4629 in ComplexMultiplicationAndExplicitReciprocity and EllipticCurveModularityPartII; whichever merges second is rebased on the first". #4628 merged on 2026-12-13, so this pull request is the second, and a maintainer reading the paragraph would not learn that the branch cannot merge as it stands. A trial merge of this head with `main` at `ded20da` conflicts in `TauCetiRoadmap/EllipticCurveModularityPartII/README.md` and nowhere else, in two lines: the needs line of §6.0e (line 661) and the Layer 6 Dependencies line (line 1012). In each, `main` rewrote `AlgebraicModularFormsAndSerreWeights §§R15.5A.1–R15.5A.2` as `§§6.1–6.2` (and elsewhere `ImaginaryQuadraticClassNumber §H3.6` as `§3.6`), while this head replaced the two gap contracts by the KatoEulerSystems citations. Both old ids still resolve through the cited roadmaps' tables of former numbering, so no citation is broken; the resolution keeps this head's KatoEulerSystems §§2.0, 4.1, 5.1 and 5.3 and takes `main`'s `§§6.1–6.2`.

After `main` is merged in, the sentences would read: "#4628 has merged; `main` is merged into this pull request, which keeps its citations of KatoEulerSystems in EllipticCurveModularityPartII §6.0e and Layer 6 with the section ids #4628 gave. #4629 edits four of these READMEs (ComplexMultiplicationAndExplicitReciprocity, EllipticCurveModularityPartII, EllipticCurveModularityTotallyReal, ModularityAndLanglandsExtensions) and conflicts with this head in the first two; whichever merges second is rebased on the first." (#4629 at `233ef48` changes exactly those four of this pull request's folders against `main`, and the trial merge conflicts in those two.)

## C02 — #4355 and #4396 are listed with the open pull requests that edit PadicMeasuresIwasawaAlgebras; both have merged, and #4186, #4189 and #4349 no longer edit it

"#3403, #4186, #4189, #4349, #4355 and #4396 also edit PadicMeasuresIwasawaAlgebras" names six pull requests as open editors of that folder. #4355 merged on 2026-12-12 and #4396 on 2026-12-13; with #4355 on `main`, the heads of #4186 (`3ff8657`), #4189 (`0f69c91`) and #4349 (`7af3054`) change none of this pull request's folders against `main`. Of the six only #3403 (`b0ef9fd`) still edits PadicMeasuresIwasawaAlgebras, and it merges with this head there without conflict (its one conflict is in SelmerIwasawaCohomology, as the paragraph says). The sentence would read: "#3403 also edits PadicMeasuresIwasawaAlgebras and does not conflict with this pull request there; #4355 and #4396 have merged."

## N01 — Part (1) of Kato's Theorem 12.5 is on p. 221 alone

Lines 661 and 1072 of the README cite "Theorem 12.5(1), pp. 221–222"; "p. 221" would match KatoEulerSystems §§5.1 and 5.3. Untouched text, carried from the previous review.

## N02 — §6.4 uses the connectedness criterion of ModularCurvesPartII §5.12 without listing it

"Geometrically connected over ℚ, since the determinant is surjective on their level subgroups" (§6.4) is the criterion of ModularCurvesPartII §5.12; the needs line of §6.4 (line 795) lists §§3.9, 5.15, 9.5 and 13.1–13.3 but not §5.12. Adding it would let an implementer find it. Carried from the previous review.

## Previous findings

The previous report had no finding; its remarks:

- C01 — repaired: the description now reads "#3027 makes the same correction of §3.2 and of the PurityOfBranchLocus §0.3 contract …, in the same words, … it merges with this pull request without conflict"; the trial merge with #3027 at `c0c64a8` is clean.
- C02 — not repaired: "#4628 and #4629 (layers divided into sections) edit twelve of them" stands, and #4628 has since merged; C01 above.
- C03 — not repaired: "#3403, #4186, #4189, #4349, #4355 and #4396 also edit PadicMeasuresIwasawaAlgebras" stands; C02 above.
- N01 — not repaired: "Theorem 12.5(1), pp. 221–222" at lines 661 and 1072; N01 above.
- N02 — not repaired: the needs line of §6.4 (line 795) lists ModularCurvesPartII §§3.9, 5.15, 9.5 and 13.1–13.3, not §5.12; N02 above.

## Verified sound

The diff since `e12f7ae` changes no statement of the folder; the rows are for the two statements of the folder that the description's account of the closed declarations cites.

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.0e contract (line 1072 and its Check): plus period `L_({p})(f,1)γ⁺`, removed Euler factor `(p+1−a_p)/p` | 11a1 at p=7 (a_7=−2, L(f,1)≈0.2538); p=2 (a_2=−2); L(f,1)=0 | (7+1+2)/7=10/7≈1.4286, 0.2538·10/7≈0.3626, README "about 0.3626"; p=2: 5/2≠0; \|a_p\|≤2√p<p+1 so the factor never vanishes; L=0 gives 0 | consistent; the law detects L(f,1)≠0, as the description says |
| §6.4 Hecke operators `T_n` on the mixed Borel/Cartan-normalizer Jacobians, by pullback along level maps and norm along the quotient by an order-ℓ subgroup, ℓ≠p | ℓ=2, ℓ=3; ℓ=p excluded | order-ℓ subgroups of E[ℓ]: ℓ+1 = 3, 4, the degree of `T_ℓ`; at ℓ=p the quotient does not preserve the level-p structure, and the README states prime-to-p only | consistent with the description's "prime-to-p Hecke operators" |

The rows for the untouched statements stand as in the previous review, of `e12f7ae`.

No section of the folder changed, so no changed section cites another roadmap; the citations the description relies on were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.0e (lines 661, 1012, 1072) | KatoEulerSystems §2.0 | yes, "2.0 Labelled classes at conductor m" | yes, as verified in the earlier full review | KatoEulerSystems is unchanged in this pull request since `e12f7ae` |
| §6.0e (line 663) | KatoEulerSystems §4.1 | yes, "4.1 Admissible coefficient places and the CM boundary" | yes, as verified in the earlier full review | |
| §6.0e (lines 661, 1072) | KatoEulerSystems §§5.1, 5.3 | yes, "5.1 The rational Kato zeta morphism", "5.3 Critical interpolation of the canonical map" | yes, as verified in the earlier full review | |

- Folder against the previous head: the diff of the folder from `e12f7ae` to `dee488e` is empty; since `e12f7ae` the pull request changed only the READMEs of ArithmeticKTheoryPartII and EllipticCurveModularityTotallyReal. Against the merge base `d2ef351` the folder changes by 18 insertions and 15 deletions: one contract heading renamed (KatoEulerSystems added as a supplier, which the description states), one docstring sentence of `Suggested.lean` (three lines), no layer or declaration removed.
- Title and description against the head (the description read at its full length from the pull request, head `dee488e`): gap tokens removed per consumer README are 12, 2, 13, 3, 3, 4, 8, 2 (ArithmeticKTheoryPartII, ArithmeticLocallySymmetricSpacesPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, EllipticCurveModularityPartII, EllipticCurveModularityTotallyReal, InertAnticyclotomicCMMainConjecture, IntegralIwasawaTheoryPartII, ModpRepresentationsOfGL2OverLocalFields): 47 in 8, split 25+4+1+17 as stated (17 = 3+1+2+1+10); the table of new units sums to 35 in 16 suppliers; 24 READMEs and four Lean files changed; this README holds no gap token and no "must provide" contract; the docstring of `Suggested.lean` names KatoEulerSystems §§2.0 and 5.3; KatoEulerSystems names §6.0e among its consumers. The description has no summary block.
- Pull requests named by the description: #4628, #4355, #4396, #5304 and #4811 merged; #3027, #4629, #3403, #4186, #4189, #4349, #4856, #5289, #5337, #5417, #5447 and #2772 open.
- Trial merges with this head: `main` (`ded20da`) conflicts in EllipticCurveModularityPartII only (two lines, C01); #4629 (`233ef48`) in ComplexMultiplicationAndExplicitReciprocity and EllipticCurveModularityPartII; #5337 (`d04e01d`) in EllipticCurveModularityPartII and KatoEulerSystems; #3403 in SelmerIwasawaCohomology; #4856 (`f31952b`) in OrdinaryAutomorphicFormsAndModularityLifting and SmoothRepresentationsOfLocalGroups; #5289 (`4afc439`) in DeformationAndDerivedPatchingAlgebra; #3027, #5417, #5447 and #2772 merge cleanly. The heads of #4186, #4189, #4349 and #5289 carry `main`'s text of this README and so show the same two-line conflict as `main`; none of them changes this folder itself.
- Two adders of one id: SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856; the second to merge renumbers its addition and its citations (the description says so).
- Dependency check: `depcheck: 35 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else. Outside the folder: only the pull request's own 23 other roadmap folders. Sources: no locator added or changed and no seeded target lies in a changed passage, so none was re-read.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third list is empty); Hecke operators on the Jacobians of the mixed Borel and Cartan-normalizer curves: owner this roadmap §6.4, built on ModularCurvesPartII §§13.1–13.2; rank zero of `A_f(ℚ)`: owner this roadmap §6.0e at this head, which #5337 would move and the description says so; nothing else shared.

Source independence: changed passages only, 0 passages changed in the folder, so none compared; largest share Kato2004, about 20 of some 85 locators by a pattern count, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2)), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

Automatic checks set aside as false positives: a rerun of the checks counts the pull request's changes to its 23 other roadmap folders as changes outside this folder; they are the pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- none
