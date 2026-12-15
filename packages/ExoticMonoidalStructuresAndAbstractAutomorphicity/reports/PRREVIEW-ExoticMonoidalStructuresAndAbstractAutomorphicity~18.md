# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines: since `a3c0f35` nothing in the folder changed, so this round read the pull request's title and description against this head. The title's new total (154) and every sentence the description gives to this roadmap agree with the head. There is no finding and no small correction; two format notes carried from the previous review remain, neither blocking, and nothing is left for a human to decide.

## N01 — AnalyticNumberTheoryPartII has no supplier subsection of its own

In the Exact supplier contracts, what is taken from AnalyticNumberTheoryPartII §5.3g is still stated inside the subsection for AutomorphicLFunctionsAndLocalFactors (line 1464), so a reader who scans the `### From …` headings does not find that supplier. A short subsection of its own, or a sentence naming it as a second supplier, would fix this.

## N02 — Untouched text: source citations carry line numbers of a private text extraction

Parenthetical citations on 64 lines of `README.md` add a reference such as "Dor23 line 748" after the source's own locator (for example at lines 141 and 501). A reader of the published paper cannot find these; the theorem, section and printed-page locators beside them suffice.

## Deferred findings

- D01 — stands

## Previous findings

The review of `a3c0f35` had no finding. Its other remarks:

- N01 — not repaired: the §5.3g contract still stands under `### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors` (line 1464); repeated above as N01.
- N02 — not repaired: 64 lines still carry "Dor23 line N"-style references; repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.5, fourth Check (inversion does not fix the centre, transpose does), which the description's sentence on §0.5 rests on | I(χ₁,χ₂) unramified, χ₁(π) = 2, χ₂(π) = 1; z = χ₁(π) + χ₂(π) | z: 2 + 1 = 3. Inversion: value on I(χ₁⁻¹,χ₂⁻¹) = 1/2 + 1 = 3/2 ≠ 3. Transpose: value on I(χ₂,χ₁) = 1 + 2 = 3 | true; agrees with the theorem of §0.5 and excludes the inverse convention | none |
| Title: "154 declared supplier gaps" | the description's own counts | 129 citations (107 of new units + 22 of main or the pins) + 25 consumer statements = 154 | consistent | none |
| Description: "four contracts of that roadmap stay declared, three on SmoothRepresentationsOfLocalGroups and one on EnhancedDerivedSheaves" | gap labels in the README at this head | 4 distinct: lines 1450, 1452, 1454 (SmoothRepresentationsOfLocalGroups) and 1508 (EnhancedDerivedSheaves) | true | none |
| Description: "The pull request changes 51 README files and twelve Lean files" | file list of the change against the merge base `72435ad` | 51 `README.md`, 12 `Suggested.lean`, in 51 roadmap folders; no other file | true | none |
| Description: §0.5 "by way of … §§SR.1.3 and SR.3.2 and Jacquet–Langlands, Theorem 2.18(i), which its references gain"; §4.1 "by way of §§SR.0.3, SR.2.1, SR.3.2 and … §SR.4.1" | README lines 139–152, 499–503, 1456–1458, 1519 | §0.5 route and *Needs:* name SR.1.3, SR.3.2, JL70 2.18(i); JL70 entry is new against the merge base; contract paragraph names SR.0.3, SR.2.1, SR.4.1, SR.3.2 | true | none |

The rows for untouched statements stand as in the previous review, of `a3c0f35`.

No section of the README changed since `a3c0f35`, so no changed section cites another roadmap; the citation table of the earlier review stands.

- Folder against `a3c0f35`: 0 changed lines in every file. The seeded sample falls in no changed passage, and the earlier sample rows stand.
- Source locators checked against the text: none new (no roadmap passage changed).
- Cross-roadmap citations resolved again at this head, by heading: AutomorphicLFunctionsAndLocalFactors AL.0.3.8, AL.0.3.9, AL.2.4.2, AL.3.4.4; GL2AutomorphicRepresentationsAndTransfer R16.2.14, R16.2.15; AnalyticNumberTheoryPartII §5.3g; SmoothRepresentationsOfLocalGroups SR.0.3, SR.1.3, SR.3.2, SR.4.1 (11 of 11 found). The citation resolver lists no citation or Lean name found nowhere.
- Library declarations opened: none new.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 31 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no output (the file declares nothing).
- Record: 13 layers at the merge base (`72435ad`), 13 at the head; no heading or Lean declaration removed or added; the folder's change against the merge base is 94 lines of `README.md` only, and `main` has not changed the folder since the merge base.
- Pull request's text against the head: the title and the part of the description that was available (it is cut after about 20,000 characters, inside the paragraph on ArithmeticLocallySymmetricSpaces). The sentences on this roadmap (the two contracts stated in §§0.5 and 4.1, the two contract paragraphs, the four contracts that stay) agree with the head. Downstream-use check not run: incremental re-review.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors; the one shared object is the isomorphism class of the weighted torus module S(F × F×), owned by AutomorphicLFunctionsAndLocalFactors AL.0.3.9 and imported in §6.1, as in the previous review. One other open pull request changes this roadmap (a metadata change marking core roadmaps); the two heads merge cleanly. The roadmap cites no id an open pull request drops and none that only an open revision defines. The ids AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 and SmoothRepresentationsOfLocalGroups §SR.5.4 that other open pull requests also add are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared (no roadmap text changed); largest share Dor23, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 0–5 and 7–9 state the main theorems of Dor, Forum Math. Pi 11 (2023) (Dor23 Theorems 2.2 and 3.52, §4); Layers 6 and 10 those of Dor's 2021 preprint on global parabolic induction. Rests on the README's summary and references and on Dor23 and Dor21 as read.

## Not verifiable

- Arm67, recorded as paywalled and cited by locator only; it enters through FunctionFieldArithmetic §0.4.
- The description past its cut. Against the merge base this roadmap also turns six further contracts into citations (AutomorphicLFunctionsAndLocalFactors AL.0.3.8 with AnalyticNumberTheoryPartII §5.3g, AL.0.3.9, AL.2.4.2, AL.3.4.4; GL2AutomorphicRepresentationsAndTransfer R16.2.14, R16.2.15); the part read does not name them, and whether the rest does was not checked.
- The description's totals for the whole pull request (106 new units, 27 suppliers, 28 consumers, 6 contracts that stay, 25 consumer statements) were not recounted beyond the file counts, the sum in the title and this roadmap's own share.

## Source issues

- none

## For the human reviewers

- none
