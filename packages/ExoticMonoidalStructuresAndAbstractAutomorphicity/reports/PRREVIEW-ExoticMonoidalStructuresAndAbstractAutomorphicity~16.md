# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review: since `6844336` the folder changed only in its two generated progress files (`PROGRESS.md` and `STATUS.md`, 35 lines), which came in with the merge of `main` and are byte for byte those of `main`; `README.md` and `Suggested.lean` are unchanged. The title's new total (139) and what the description says of this roadmap agree with this head. There is no finding and no small correction; two format notes carried from the previous review remain, neither blocking, and nothing is left for a human to decide.

## N01 — AnalyticNumberTheoryPartII has no supplier subsection of its own

In the Exact supplier contracts, what is taken from AnalyticNumberTheoryPartII §5.3g is still stated inside the subsection for AutomorphicLFunctionsAndLocalFactors (line 1464), so a reader who scans the `### From …` headings does not find that supplier. A short subsection of its own, or a sentence naming it as a second supplier, would fix this.

## N02 — Untouched text: source citations carry line numbers of a private text extraction

Parenthetical citations on 64 lines of `README.md` add a reference such as "Dor23 line 748" after the source's own locator (for example at lines 141 and 501). A reader of the published paper cannot find these; the theorem, section and printed-page locators beside them suffice.

## Deferred findings

- D01 — stands

## Previous findings

The review of `6844336` had no finding. Its other remarks:

- N01 — not repaired: the §5.3g contract still stands under `### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors` (line 1464); repeated above as N01.
- N02 — not repaired: 64 lines still carry "Dor23 line N"-style references; repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.5, third Check (endomorphisms of the unit commute, no associator), which the new progress text cites as proved | (Vect_ℂ, ⊗, ℂ); a one-object category with End = S₃ and ⊗ = composition | End(ℂ) = ℂ: fg = gf. S₃: interchange needs (12)(123) = (123)(12), but these are (23) and (13); no such bifunctor, so no counterexample | true; pinned Tau Ceti has `TauCeti.WeakSymmetricTensorStructure.commute_unitEnd` (TauCeti/CategoryTheory/Monoidal/WeakSymmetric.lean) | none |
| Title: "139 declared supplier gaps" | the description's own counts | 121 citations (104 new units + 17 on `main` or the pins) + 18 consumer statements (2 + 1 + 9 + 1 + 2 + 1 + 2) = 139 | consistent | none |
| Description: "four contracts of that roadmap stay declared, three on SmoothRepresentationsOfLocalGroups and one on EnhancedDerivedSheaves" | gap labels in the README at this head | 4 distinct: lines 1450, 1452, 1454 (SmoothRepresentationsOfLocalGroups) and 1508 (EnhancedDerivedSheaves) | true | none |
| Description: §5.3g named "in the *Needs:* lines of §§0.4, 1.1, 4.2 and 6.1, in the dependencies of Layers 0, 1, 4 and 6 and in its contract" | occurrences of §5.3g in the README | 9 lines: 135, 160, 188, 251, 542, 566, 731, 820, 1464 = 4 *Needs:* + 4 Dependencies + 1 contract | true | none |

The rows for untouched statements stand as in the previous review, of `6844336`.

No section of the README changed, so no changed section cites another roadmap; the citation table of the previous review stands.

- Folder against `6844336`: 35 changed lines, all in `PROGRESS.md` and `STATUS.md`, identical to `main`'s copies (generated progress record); `README.md` and `Suggested.lean`: 0 changed lines. The seeded sample falls in no changed passage, and the previous sample rows stand.
- Source locators checked against the text: none new (no roadmap passage changed).
- Cross-roadmap citations resolved: none new; the citation resolver lists no citation or Lean name found nowhere.
- Library declarations opened: `commute_unitEnd` and `braiding_hom_app_unit_app_unit` in TauCeti/CategoryTheory/Monoidal/WeakSymmetric.lean at the pin, which the new progress text links.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no output (the file declares nothing).
- Record: 13 layers at the merge base (`66d1f26`), 13 at the head; no heading or Lean declaration removed or added; the folder's change against the merge base is 94 lines of `README.md` only.
- Pull request's text against the head, read in full as it stands on the pull request: 51 `README.md` and 7 `Suggested.lean` files change against the merge base, all in the folders the pull request owns, as "README files (51) and seven Lean files" says. The paragraph on §§0.5 and 4.1 agrees with lines 139–152, 499–503, 1456–1458; JL70 is an entry the References gain against the merge base. The sentence on the lines shared with the gap-closing change on `main` (§10.5 *Needs:*, Layer 10 dependencies, Scope and ownership) agrees with lines 1244, 1268 and 1430, which carry FunctionFieldArithmetic §7.7, GL2AutomorphicRepresentationsAndTransfer §§R16.2.14–R16.2.15 and, in the last two, AutomorphicLFunctionsAndLocalFactors AL.3.4.4. The pull request's head has since moved two commits past `a3c0f35`; neither touches this folder. Downstream-use check not run: incremental re-review.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors; the one shared object is the isomorphism class of the weighted torus module S(F × F×), owned by AutomorphicLFunctionsAndLocalFactors AL.0.3.9 and imported in §6.1, as in the previous review. One other open pull request changes this roadmap (a metadata change marking core roadmaps); the two heads merge cleanly, and the description names it. The roadmap cites no id an open pull request drops. The ids AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 and SmoothRepresentationsOfLocalGroups §SR.5.4 that other open pull requests also add are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared (no roadmap text changed; the changed lines are the generated progress record); largest share Dor23, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 0–5 and 7–9 state the main theorems of Dor, Forum Math. Pi 11 (2023) (Dor23 Theorems 2.2 and 3.52, §4); Layers 6 and 10 those of Dor's 2021 preprint on global parabolic induction. Rests on the README's summary and references and on Dor23 and Dor21 as read.

## Not verifiable

- Arm67, recorded as paywalled and cited by locator only; it enters through FunctionFieldArithmetic §0.4.
- The description's totals for the whole pull request (106 new units, 27 suppliers, 28 consumers, 6 contracts that stay) were not recounted beyond the file counts, the sum in the title and this roadmap's own share.

## Source issues

- none

## For the human reviewers

- none
