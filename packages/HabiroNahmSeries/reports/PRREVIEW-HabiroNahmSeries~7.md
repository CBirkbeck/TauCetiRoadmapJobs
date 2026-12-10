# Review of HabiroNahmSeries (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `8679e99`. The change is confined to the two generated progress files of the folder (`STATUS.md` and `PROGRESS.md`), which arrive with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and the sections of other roadmaps that this README cites still exist at this head. The previous review had no findings; its small correction is repaired and its format note is not. There are no findings; one small correction (four supplier gaps carried from `main`) and one format note, neither blocking. Nothing is left for a human beyond the standing source-status bullets.

## C01 — Four supplier gaps carried from `main` are still declared as gaps

The README still names four statements as gaps of its suppliers rather than citing a section that states them: the integral Bloch comparisons (in §1.5, the Layer 1 Dependencies and the K3BlochGroups contract, lines 304, 348 and 2196), the Habiro module and descent contract (the HabiroNumberFields contract, line 2251), the higher Habiro comparison (the downstream paragraph on §7.7, line 2156) and the finite-Chern cyclic comparison. An implementer cannot tell from a gap token which section of the supplier to open, or whether one exists. None was introduced by this pull request, so this does not block.

Two of the passages already name supplier sections beside the token (K3BlochGroups §§3.1, 3.3–3.5, 3.13–3.16 and Layer 4 at line 2196; HabiroNumberFields §§3.8–3.12 at line 2251). Where those sections state what is used, the token can simply go and the citation stands alone; where they do not, the statement would be added to the supplier in this pull request as a new section at the end of the layer whose subject it is (K3BlochGroups Layers 3–4 and 6; HabiroNumberFields Layers 0–3; HabiroCohomologyFoundations Layers 5, 7 and 9) and cited by its id, or stated in this roadmap if it is special to it.

## N01 — Ten locators give a line of a text extraction beside the source's own number

In untouched text, ten parentheses add a line number of a text extraction after the theorem, equation or page ("CGZ line 1763" in §2.7, line 697; also lines 706, 708, 1273, 1297, 1305, 1597, 1661, 1983 and 2283). A reader holding the paper cannot resolve them; the source's own numbers beside them suffice, so the line numbers can simply go.

## Questions for the author

- In §2.7 (untouched text), the modular transformation of the Andrews–Gordon theta quotient, CGZ (48), is used for every odd n = 2r+3, while QSeriesPartitionsAndMockModularForms §5.8 gives the transformation law for the Rogers–Ramanujan functions (n = 5). Is the general case derived here from Mathlib's `jacobiTheta₂_functional_equation` and QSeries §5.2, or expected from a supplier? The README names neither; I did not trace whether the radial comparison of §2.7 can avoid it. (Carried from the previous review; the text is unchanged.)

## Previous findings

The previous report (of `8679e99`) had no findings (no R-numbered remark). Its small correction and format note at this head:

- C01 — repaired: the description now reads "with exceptions in nine units" and "HabiroNahmSeries §5.8 is a further exception to the note on sources above: it cites Mozgovoy, *A computational criterion for the Kac conjecture* (arXiv v2), Appendix A, Lemma 20 and Corollary 21, p. 9".
- N01 — not repaired: the README is unchanged; "CGZ line 1763" (line 697) and nine more remain. Written again as N01 above, with the tenth place (line 1983) the previous count missed.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.2 existence and uniqueness of the positive solution, as the new progress text cites it (positive definite for existence, semidefinite for uniqueness) | A=1; A=2; A=1/2; A=0; A=[[1,1],[1,1]] | x=1/2; x=(√5−1)/2≈0.6180, 1−x=0.3820=x²; x=(3−√5)/2, degree 2 over ℚ; A=0: 1−x=1 forces x=0∉(0,1), no solution; singular A: x=y golden, unique | agrees with README §1.2 and its Checks | none |
| §1.4 boundary of ∑[x_i], doubled class, and the diagonal obstruction, as the status text cites them | A=1 over ℚ, x=1/2; A=2 golden | boundary ∑A_ij x_i⊗x_j reduces to y⊗y, y=∏x_i^(A_ii), 2-torsion; A=1: y=1/2 not a square in ℚ, class needs doubling; A=2: y=x², vanishes | agrees with README §1.4 ("killed by 2"; even diagonal sufficient) | none |
| Hessian value quoted in the progress text for A=2 | x=(√5−1)/2 | x/(1−x)=1.6180, A+x/(1−x)=3.6180=(5+√5)/2 | agrees | none |

The rows for the untouched statements stand as in the previous review, of `8679e99`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (plethystic exponential of §5.8) | SymmetricFunctions §4.5 | yes, "4.5 The plethystic exponential" | yes | its README is unchanged since `8679e99`, where the previous review read it |
| §5.8 remark and Layer 5 Dependencies | SchemeKTheoryOperations §6.2.2 | yes, "6.2.2 Universal identities, specialness and Newton operations" | yes | since `8679e99` that README changed only three module names in its library table |
| Layer 2, 4 and 7 Dependencies | QSeriesPartitionsAndMockModularForms §§3.6, 3.7, 5.2, 5.8 | yes, all four headings | yes | its README is unchanged since `8679e99` |

No section of the README changed in this round; the rows are the citations of the pull request's own change to the folder, resolved again at this head.

- Changed passages: `STATUS.md` and `PROGRESS.md` only (27 insertions, 18 deletions), byte-identical to `main`'s; `README.md` and `Suggested.lean` have no difference from `8679e99`. Against the merge base the folder's change is the README alone, 33 insertions and 11 deletions, no heading or layer removed.
- Source locators checked against the text: none new; no seeded target lies in a changed passage and no README passage is flagged unverified.
- Library declarations opened at the pin: none; the diff touches no library name used by the README or the Lean file.
- Cross-roadmap citations resolved (6): SymmetricFunctions §4.5, SchemeKTheoryOperations §6.2.2, QSeriesPartitionsAndMockModularForms §§3.6, 3.7, 5.2, 5.8, at this head; CountingBundlesAndHallAlgebrasOfCurves cites HabiroNahmSeries §5.8, which stands.
- Automatic checks: the worker's run passed every check; the note on the bare `import Mathlib` is not a remark. Elaboration of `TauCetiRoadmap/HabiroNahmSeries/Suggested.lean`: exit 0, seven `declaration uses sorry` warnings, nothing else.
- Dependency check: `depcheck: 33 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder against the base: 45 other roadmap folders, each one the pull request's own as listed for this review; nothing else.
- Pull request's text: the title and description say 60 closed gaps, list HabiroNahmSeries §5.8 among the new sections and name its Mozgovoy citation; nothing in them is contradicted by this folder at this head.

Overlap check: read HabiroNumberFields, HabiroCohomologyFoundationsPartII, QSeriesPartitionsAndMockModularForms, and SymmetricFunctions for the plethystic exponential; nothing shared with the first three; SymmetricFunctions §4.5 owns Ω[·] on Λ̂ over special λ-rings and this roadmap owns Exp and Log over complete Adams-filtered ℚ-algebras, the boundary stated in Scope and ownership. No open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only; the changed passages are generated progress text that cites no source, so 0 passages were compared with 0 sources; largest share GSWZ, 114 of 241 source mentions (count carried from the earlier review of the same text); the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layer 4 is the direction "modular Nahm sum implies torsion Bloch class" of Nahm's conjecture, Calegari–Garoufalidis–Zagier (2017), Theorem 7.5; Layers 5–7 build the Habiro-ring membership of Garoufalidis–Scholze–Wheeler–Zagier (2024). Rests on the README's statement of purpose and on CGZ and GSWZ, read at their locators in the earlier reviews.

## Not verifiable

- The untouched mathematics and its locators are carried from the earlier reviews.
- The Tau Ceti declarations the progress text links to were not opened: the text is generated, identical to `main`'s, and names commits of the library later than the pin.

Automatic checks set aside as false positives: a hand-run of the checks reported the pull request's other roadmap folders as changes outside this folder; they are the pull request's own folders, each with a review of its own, and the comparison with the base shows no other change.

## Source issues

- none

## For the human reviewers

- **Scope.** The source cited most, GSWZ, is cited as an arXiv preprint (2412.04241) with no journal reference in the README's References; GW is an arXiv preprint and Wagner an author-hosted thesis.
- **Licence.** Wagner's thesis is read from the author's page (README References); its licence status was not examined.
