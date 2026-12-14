# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder did not change since `b9c2d6d`, so the round read the pull request's title and description against this head. Every sentence of them that concerns this roadmap agrees with the head (the four citations of §§1.1, 1.4, 2.4–2.5, the new §5.7, the one line of `Suggested.lean`, the clean merge with #5277), and the title's count and the description's totals recompute. One small correction, carried from the previous review and not blocking: three supplier gaps inherited from `main` remain declared. Nothing is left for a human to decide.

## C01 — Three supplier gaps inherited from `main` remain declared (§§1.6, 4.2, 4.4 and the supplier contracts)

The README still declares `ext1-finite-length-into-compact-induction` (§1.6, the Layer 1 Dependencies and the contracts from PadicLocalLanglandsForGL2Qp), `filtered-grade-equality` (§4.2) and `enveloping-auslander-regular` (§4.4), so a reader looking for who proves these three statements finds contracts instead of sections. The description lists the first in its table of declarations that are not closed, with the reason (the cited proof, DEG, Lemma 4.2.1, covers `p ≥ 5`).

The repair, which need not be made here: for the first, a new section at the end of Layer 2 of PadicLocalLanglandsForGL2Qp stating the finiteness of `Ext¹_{G′}(π, I(σ))` for every `p`, cited from §1.6, or the statement in this roadmap if it is special to it. For the other two, #5277 at its present head (`a7e3662`) already cites NoncommutativeAndEquivariantIwasawa §§0.16–0.17 in their place, in lines this pull request does not touch.

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report (of `b9c2d6d`) had no finding. Its one small correction:
- C01 (three inherited gaps) — not repaired: the three tokens stand at lines 609 and 636, 1309 and 1312, 1367 and 1371, and in the contracts; written again as C01 above.

## Verified sound

| Statement | Instances tried | Roadmap / description side | Control side | Result; change |
|---|---|---|---|---|
| `exists_coind_approximation_of_lattice` (the one Lean line the pull request changes; the description says the statement is unchanged) | the term `⟨B.subtype, continuous_subtypeVal⟩` against the pinned Mathlib | head writes `continuous_subtypeVal : Continuous Subtype.val` | pin: `continuous_subtype_val` is a deprecated alias of `continuous_subtypeVal` (`Mathlib/Topology/Constructions.lean`); same term, same type | statement identical; none |
| Title, "55 declared supplier gaps" | the bullets of the description summed | `35 + 2 + 4 + 6 + 4 + 1 + 2 + 1` | `= 55` | agree; none |
| "35 new units in 12 supplier roadmaps" | rows of the table of new units counted | `11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1` over 12 rows | `= 35` | agree; none |
| "These 17 stay declared" | tokens of the table counted in the full description | 15 rows, two of them with two tokens | `13 + 2·2 = 17`; this roadmap's row names `ext1-finite-length-into-compact-induction` | agree; none |
| "Files changed: 24 README files" and six `Suggested.lean` | the pull request's diff against `main` | 24 READMEs; `Suggested.lean` of this roadmap, BreuilKisinModules, EnriquesSurfacesAndIntegralNonexistence, CstConjectureForDaggerVarieties, ProetaleCohomologyOfPAdicCurvesAndTowers, AutomorphicCongruences | diff: 30 files, 24 READMEs, those six Lean files | agree; none |
| "the two pull requests' versions of that README merge without conflict" | three-way merge of this README with #5277 at `a7e3662`, base `66d1f26` | description: no conflict, no shared line | merge: 0 conflicts | agree; none |

The rows for the untouched statements stand as in the previous review, of `b9c2d6d`.

No section of the folder changed since `b9c2d6d`, so no citation table is due; the five supplier sections the previous table resolved were looked up again at this head: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.15–R07.5.18 and PadicLocalLanglandsForGL2Qp §6.13 are present, and the lines that folder changed since `b9c2d6d` lie outside §§R07.5.15–R07.5.18 (PadicLocalLanglandsForGL2Qp did not change).

- Source locators checked against the text: 0 this round (no passage changed; the seeded sample falls in untouched text and was not re-read).
- Library declarations opened at the pin: 1 (`continuous_subtypeVal` and its deprecated alias, `Mathlib/Topology/Constructions.lean`).
- Cross-roadmap citations resolved at this head: 5 sections looked up again (above); this folder against `main`: one heading added (§5.7), none removed, one line of `Suggested.lean`, no declaration added, removed or restated, no layer removed or retitled, as the description says.
- Description, sentences on this roadmap: the first bullet's line on `Suggested.lean`, the bullet "4 more declarations become citations", the row of §5.7 in the table of new units, the row of the table of declarations not closed, and §5.7 in the note on targets resting on a cited source (BHHMS23): each agrees with the head. The full description was read, not only its first 20,000 characters.
- Other open pull requests on this roadmap: #5277 at `a7e3662` merges this README without conflict and its §4.2 cites NoncommutativeAndEquivariantIwasawa §0.16 with both facts of D01; #5417 merges cleanly. AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this pull request, #3027 and #4856: the second to merge renumbers its addition and its citations.
- Dependency check: `depcheck: 29 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed all of them on this head; a rerun on the folder alone reports only the pull request's other folders, which are its own. Elaboration of `Suggested.lean`: 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192, 214) and nothing else. No Lean statement changed since `b9c2d6d`, so no padding probe was due.

Overlap check: read ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, HilbertModularVarietiesAndShimuraCurvesPartII and PadicLocalLanglandsForGL2Qp (as in the previous review; nothing in this folder changed); the fixed-central-character `Ext¹` finiteness has one owner, PadicLocalLanglandsForGL2Qp §6.13, and the Barthel–Livné statements one owner, FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.16–R07.5.18, both cited here; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage of the folder changed; largest share of the README's locators BHHMS23, as in the previous review; arrangement not compared, no layer added, removed or reordered.

Research link: §5.7 is the reduction formula for generic tame types of `GL₂(k_F)` that Breuil–Herzig–Hu–Morra–Schraen (BHHMS23, Proposition 2.4.3) use for multi-type deformation rings and the Gelfand–Kirillov bound for mod `p` cohomology of Shimura curves, resting on Dotto–Le (DL21) and Le–Le Hung–Levin (LLHL19); from the README summary and BHHMS23 §§2.4, 4.1.

## Not verifiable

- BARTHEL-LIVNE94, Proposition 18, Theorem 30, Theorems 33–34 and Corollary 36: cited by locator, the text is not held (waived).
- The description's sentences about other folders (the split of the 35 citations by consumer, the notes on each other roadmap) were not checked against those folders: each has a review of its own.
- Diamond 2007, Propositions 1.1 and 1.3, and Herzig 2009, Appendix, Theorem 3.4 (as in the previous review): not among this roadmap's sources and not read.

## Source issues

- none

## For the human reviewers

- none
