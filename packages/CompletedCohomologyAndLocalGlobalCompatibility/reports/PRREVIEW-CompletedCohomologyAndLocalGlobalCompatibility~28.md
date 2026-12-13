# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5277 at dee488e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `17a0a45` (0 lines), so this round read the title and the description, as they stand now, against this head. The title's new count of 47 closed declarations and the description's breakdown agree with the pull request's diff, and what the description says of this folder (three new units §§5.13–5.15, three corrected sentences of §5.1, ArithmeticGaloisDuality §D7.5 as the supplier of §5.15) is what the head shows. No finding and no small correction; one carried format note, not blocking. Nothing is left for a human to decide.

## N01 — EP 2.16 is a definition, not a lemma

In §5.13 (the statement, line 2437, and the source line, line 2446), "the rationality Lemmas 2.14–2.17" and "2.14–2.17" include EP Definition 2.16. "Lemmas 2.14, 2.15 and 2.17, with Definition 2.16" would be exact.

## Previous findings

The previous review (of `17a0a45`) had no finding and no small correction. Its one remark:

- N01 — not repaired: "the rationality Lemmas 2.14–2.17" stands in §5.13, and its source line reads "EP, Lemmas 2.3, 2.5, 2.6, 2.8 with its proof, 2.9 and 2.14–2.17"; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Title: "Close 47 declared supplier gaps" | distinct gap tokens of each changed README at the merge base that the head no longer has | ArithmeticKTheoryPartII 12, CompletedCohomology…PartII 13, IntegralIwasawaTheoryPartII 8, InertAnticyclotomicCMMainConjecture 4, EllipticCurveModularityPartII 3, EllipticCurveModularityTotallyReal 3, ArithmeticLocallySymmetricSpacesPartII 2, ModpRepresentationsOfGL2OverLocalFields 2; sum 47 | agree | none |
| Description: "25 of the new units, 4 … on `main`, 1 … Tau Ceti, and 17 … consumers" | its own breakdown | 25 + 4 + 1 + 17 = 47; the 17 = 3 + 1 + 2 + 1 + 10; the 4 = 2 + 1 + 1 | agree | none |
| Description: "Citations in 8 consumer roadmaps" | folders whose README loses a token | 8 folders (the row above) | agree | none |
| Description: the 4 "of sections that `main` already had" | headings on main | KatoEulerSystems §§2.0, 5.3 (with 4.1, 5.1), SchemeKTheoryOperations §6.14, OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.14: each a heading on main; AdicSpacesPartIII §R2.14 also on main | agree | none |
| Description: "35 new units in 16 supplier roadmaps" | rows of its table | 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35; 16 rows | agree | none |
| Description: "closes every declaration of CompletedCohomology…PartII, thirteen in all" | tokens in that README | 13 at the merge base, 0 at the head; 10 cited (4 here: §5.13 twice, §§5.14, 5.15; 2+1+1+1+1 elsewhere) + 3 stated in the consumer | agree | none |
| Description: "ArithmeticKTheoryPartII's remaining ten" | its 12 lost tokens; the sections listed | 12 − 1 (§6.14 on main) − 1 (IntegralIwasawaTheory §12.7) = 10; §§0.6–0.7, 4.6–4.7, 5.5, 7.8–7.10, 8.7–8.8: 2+2+1+3+2 = 10; 0 tokens kept | agree | none |
| Description: "These 13 stay declared"; "8 more … seven keep their token" | rows of its table; its list | 13 rows; 4 (CMRankZeroConverse) + 2 (RankOneConverse) + 1 (ZagierConjecturePolylogarithms) = 7, the eighth closed on main | agree | none |
| Description: "README files (24) and four Lean files" | diffstat against the base | 28 files: 24 `README.md`, 4 `Suggested.lean`; none outside `TauCetiRoadmap/` | agree | none |
| Description: this folder's row "§§5.13–5.15" and the §5.1 note | folder diff against the base: 70 insertions, 5 deletions | headings added: §§5.13, 5.14, 5.15 and two supplier-contract subsections; none removed; no Lean declaration added or removed; 7 layers at base and head | agree | none |
| §5.14, first Check (the description's note on §5.1 and §5.14 rests on it) | `n = 1`, `F = ℚ_5`, `x_Z(5) = [2]` | `2·3 = 6 ≡ 1 (mod 5)`, so `[2]⁻¹ = [3]`; the group element 5 acts by `[3]` on the specialisation, `[2]` on the dual; the untransposed reading gives `[2] ≠ [3]` | Check true and separates the two conventions; agrees with the description's "Z acts by `ξ⁻¹` … and on its smooth Pontryagin dual by ξ" | none |
| §5.15, second Check (the description's note on §5.15 cites the section) | `n = 1` | fixed-weight locus `n² + [F:ℚ_p]n(n−1)/2 = 1`; whole space `n² + [F:ℚ_p]n² = 1 + [F:ℚ_p] ≥ 2` | 1 < 2: a fixed-weight locus is no union of components | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `17a0a45`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.15 | ArithmeticGaloisDuality §D7.5 (*Local duality over finite and local coefficient fields*) | yes, on main, a labelled statement inside §D7.5; this pull request does not change that folder | yes: for K finite over `ℚ_p` and κ a finite extension of `ℚ_p`, the pairing `Hⁱ(G_K, V) × H^{2−i}(G_K, V^∨(1)) → κ` is perfect | reread this round |
| §5.15 | LocalGaloisDeformationRings §1.18 | yes, at this head | yes: completed local ring at a closed point, power series ring when `H² = 0` | heading present; unchanged section |
| §5.15 | LocalGaloisDeformationRings §3.4 | yes, at this head | yes: potentially semistable deformation ring of fixed type | heading present; unchanged section |

- Source locators checked against the text: none new this round. None of the fifteen sampled targets lies in a changed passage, since the folder did not change; §§5.13–5.15 were reread against the description's notes on them (the EP, Gabriel, CEGGPS, BIP, IYE and BIPD locators it names are the ones the sections give). The README flags no locator as unverified.
- Library declarations opened: none; `Suggested.lean` is unchanged and declares no theorem (its docstring says why).
- Cross-roadmap citations resolved: 3 supplier units (above) and the Part II citations of §§5.13–5.15 (12 occurrences at this head).
- Record: 7 layers at the merge base and at the head; no layer or heading removed or retitled.
- Changes outside the folder: 27 files in the 23 other folders the pull request names as its own; none elsewhere. Since `17a0a45`: two READMEs (ArithmeticKTheoryPartII, EllipticCurveModularityTotallyReal); this README names neither roadmap.
- Dependency check: `depcheck: 36 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. A rerun for this folder alone reports only the pull request's other folders as changes outside it; they are the pull request's own. Elaboration of `Suggested.lean`: exit 0, no output.
- Pull request text: title and the description's prose read in full on the live text (35,125 characters; the quoted copy is cut inside the note on the nine corrected sentences). It has no summary block. Its paragraph on other open pull requests gives the conflicts as they are now: #4628 in EllipticCurveModularityPartII, #4629 in ComplexMultiplicationAndExplicitReciprocity and EllipticCurveModularityPartII, #5337 in EllipticCurveModularityPartII and KatoEulerSystems, each with "whichever merges second is rebased on the first"; none conflicts with this head in this folder, and the second §SR.5.4 of #4856 is named with its renumbering rule.

Overlap check: the scopes of GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp and HilbertModularVarietiesAndShimuraCurvesPartII were read in the earlier reviews and the folder has not changed since; nothing shared. Local Tate duality over a finite extension of `ℚ_p` is owned by ArithmeticGaloisDuality and cited. The second §SR.5.4, of #4856, concerns SmoothRepresentationsOfLocalGroups, and the description names it: the second to merge renumbers its addition and its citations.

Source independence: changed passages only: none in the folder since `17a0a45`, so no passage was compared this round and no new source locator gives a share to report; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016) and Emerton–Paškūnas (2020); §§5.14–5.15 are inputs of Böckle–Iyengar–Paškūnas's density of crystalline points (2023). Rests on the README's summary and on EP §§1–2, BIPD §§3–4.

## Not verifiable

- The description's claims about folders other than this one (that the four Lean files build, the hypotheses of GL2ModularityLifting §§5.19–5.22, the Artin formula of ArithmeticKTheoryPartII, the cycle statistics, the five requests left for a later pass) were not checked here beyond the counts above; each folder has its own review.
- EP, CEGGPS, BIP, IYE, NAK14 and GABRIEL62 were not reopened this round: the sampled targets lie in text the earlier reviews read against them and that has not changed.

## Source issues

- **Misprint** in CEGGPS at §4.22, the paragraph before Corollary 4.26, p. 70: the source says Z acts by `ξ⁻¹` on the smooth category and by ξ on the compact one; it should be ξ on the smooth side and `ξ⁻¹` on the compact side for the group action, as its p. 67 implies; affects nothing.
- **Misprint** in EP at Lemmas 2.6 and 2.9, pp. 343–344: the source says that tensoring a capturing family with any finite-dimensional W preserves capture; it should require W ≠ 0, since the zero family captures no nonzero module; affects nothing.

## For the human reviewers

- none
