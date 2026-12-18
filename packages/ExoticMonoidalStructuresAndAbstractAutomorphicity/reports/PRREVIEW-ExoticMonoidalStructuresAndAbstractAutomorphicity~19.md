# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines: since `05a3627` nothing in the folder changed, so this round read the pull request's title and description, as they stand now, against this head. The title's new total (187) agrees with the description's own counts, the file counts agree with the change, and every sentence the description gives to this roadmap agrees with the head. There is no finding and no small correction; two format notes carried from the previous review remain, neither blocking, and nothing is left for a human to decide.

## N01 — AnalyticNumberTheoryPartII has no supplier subsection of its own

In the Exact supplier contracts, what is taken from AnalyticNumberTheoryPartII §5.3g is still stated inside the subsection for AutomorphicLFunctionsAndLocalFactors (line 1464), so a reader who scans the `### From …` headings does not find that supplier. A short subsection of its own, or a sentence naming it as a second supplier, would fix this.

## N02 — Untouched text: source citations carry line numbers of a private text extraction

Parenthetical citations on 64 lines of `README.md` add a reference such as "Dor23 line 748" after the source's own locator (for example at lines 141 and 501). A reader of the published paper cannot find these; the theorem, section and printed-page locators beside them suffice.

## Deferred findings

- D01 — stands

## Previous findings

The review of `05a3627` had no finding. Its other remarks:

- N01 — not repaired: the §5.3g contract still stands under `### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors` (line 1464); repeated above as N01.
- N02 — not repaired: 64 lines still carry "Dor23 line N"-style references; repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1 (E = ⊕χ c-Ind_K^G(χ∘det); E_c ≠ 0 exactly on blocks with a one-dimensional representation), which the description's sentence on §4.1 rests on | χ = 1; two extensions χ̃, χ̃′ of one χ; T_π on I(χ₁,χ₂) with χ₁(π) = 2, χ₂(π) = 1 | χ̃′/χ̃ unramified, so one block per χ: summands ↔ characters of O× ↔ such blocks. T_π scalar q^(1/2)(2 + 1), same after swapping χ₁, χ₂: S₂-invariant on both sides | true; consistent with the centre element of §0.5 (value 3) | none |
| Title: "187 declared supplier gaps" | the description's own counts | 140 citations (107 of new units + 33 of main or the pins) + 47 consumer statements = 187 | consistent | none |
| Description: "four contracts of that roadmap stay declared, three on SmoothRepresentationsOfLocalGroups and one on EnhancedDerivedSheaves" | gap labels in the README at this head | 4 distinct: lines 1450, 1452, 1454 (SmoothRepresentationsOfLocalGroups) and 1508 (EnhancedDerivedSheaves) | true | none |
| Description: "The pull request changes 51 README files and fifteen Lean files" | file list of the change against the merge base `5cf9e1b` | 51 `README.md`, 15 `Suggested.lean`, in 51 roadmap folders; no other file | true | none |
| Description: §0.5 "by way of … §§SR.1.3 and SR.3.2 and Jacquet–Langlands, Theorem 2.18(i), which its references gain"; §4.1 "by way of §§SR.0.3, SR.2.1, SR.3.2 and … §SR.4.1" | README lines 139–152, 499–503, 1456–1458 and the References | §0.5 route and *Needs:* name SR.1.3, SR.3.2, JL70 2.18(i); the JL70 entry is in the References; the two contract paragraphs name SR.1.3, SR.3.2 and SR.0.3, SR.2.1, SR.4.1, SR.3.2 | true | none |

The rows for untouched statements stand as in the previous review, of `05a3627`.

No section of the README changed since `05a3627`, so no changed section cites another roadmap; the citation table of the earlier review stands.

- Folder against `05a3627`: 0 changed lines in every file. The seeded sample falls in no changed passage, and the earlier sample rows stand.
- Source locators checked against the text: none new (no roadmap passage changed). For the scope check, the venue of Dor23 was read from the first page of its text (Dor23 line 5: Forum of Mathematics, Pi (2023), Vol. 11:e20, received, revised and accepted dates at line 12) and Dor21 from its first page (arXiv:2102.11820v1, February 2021).
- Cross-roadmap citations resolved again at this head, by heading: SmoothRepresentationsOfLocalGroups SR.0.3, SR.1.3, SR.2.1, SR.3.2, SR.4.1 (5 of 5 found). The citation resolver lists no citation or Lean name found nowhere.
- Library declarations opened: none new.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 42 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no output (the file declares nothing).
- Record: 13 layers at the merge base (`5cf9e1b`), 13 at the head; no heading or Lean declaration removed or added; the folder's change against the merge base is 94 lines of `README.md` only. The change touches no file outside the roadmap folders the pull request names as its own.
- Pull request's text against the head: the title and the part of the description that was available (it is cut inside the paragraph on ReductiveGroupsPartIII). The sentences on this roadmap (the two contracts stated in §§0.5 and 4.1, the two contract paragraphs, the four contracts that stay) agree with the head. Downstream-use check not run: incremental re-review.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors; the one shared object is the isomorphism class of the weighted torus module S(F × F×), owned by AutomorphicLFunctionsAndLocalFactors AL.0.3.9 and imported in §6.1, as in the previous review. One other open pull request changes this roadmap (a metadata change marking core roadmaps); the two heads merge cleanly. The roadmap cites no id an open pull request drops and none that only an open revision defines. The ids that other open pull requests also add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7; IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11) are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared (no roadmap text changed); largest share Dor23, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 0–5 and 7–9 state the main theorems of Dor, Forum Math. Pi 11 (2023) (Dor23 Theorems 2.2 and 3.52, §4); Layers 6 and 10 those of Dor's 2021 preprint on global parabolic induction. Rests on the README's summary and references and on Dor23 and Dor21 as read.

Scope: mainstream mathematics — Dor, Forum of Mathematics, Pi 11 (2023), e20 (Cambridge University Press; venue read on the article's first page) carries the local and adelic headlines and defines the central notions; Dor's arXiv preprint 2102.11820 (2021) carries the induction headlines and counts with it. No cited author matches the pull request's author.

## Not verifiable

- Arm67, recorded as paywalled and cited by locator only; it enters through FunctionFieldArithmetic §0.4.
- The description past its cut. Against the merge base this roadmap also turns six further contracts into citations (AutomorphicLFunctionsAndLocalFactors AL.0.3.8 with AnalyticNumberTheoryPartII §5.3g, AL.0.3.9, AL.2.4.2, AL.3.4.4; GL2AutomorphicRepresentationsAndTransfer R16.2.14, R16.2.15); the part read does not name them, and whether the rest does was not checked.
- The description's totals for the whole pull request (106 new units, 27 suppliers, 29 consumers, 3 contracts that stay with a sentence, 47 consumer statements) were not recounted beyond the file counts, the sum in the title and this roadmap's own share.
- Whether Dor21 has appeared in a journal since: only its arXiv version was read.

## Source issues

- none

## For the human reviewers

- none
