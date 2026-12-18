# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `05a3627`, whose subject is the title and description as they stand now. The folder is identical to the one the previous review accepted. The title's 187 is the sum the description gives (140 citations and 47 declarations closed by the consumers' own statements), the file counts (51 README files, fifteen Lean files) match the change, and every sentence about this roadmap agrees with the files at this head. No finding and no small correction; four format notes carried over from untouched text, none blocking. Nothing is left for a human to decide.

## N01 — Untouched text: locators by line numbers of a private text extraction

96 README lines still carry a locator of the form "S16 line 2408". The section, equation and printed page stand beside each one, so the "line N" parts can be dropped.

## N02 — The Layer 0 dependency list does not name the degree that §0.2 needs

The *Needs:* line of §0.2 names `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`; the Dependencies list that closes Layer 0 names only `FixedRank` and `FixedRank.pullback`.

## N03 — "The general coherent Ext–Hom contract" (line 1561) follows a derivation, not a contract

"The coherent Ext–Hom duality above" would match what precedes it, now that the roadmap declares no contract.

## N04 — The kernel of §10.6 is written so that the denominator can be read once or g times

In the definition of §10.6 (line 1303), `Ω^g=∑_λ T^{|λ|}∏_{i=1}^g N_λ(u_i)/N_λ(1)` can be read with `N_λ(1)` inside the product; M18, equation (1), and the second Check of §10.6 have it once. Writing `(∏_{i=1}^g N_λ(u_i))/N_λ(1)` removes the doubt.

## Previous findings

The review of `05a3627` had no finding (no R-numbered point) and no small correction. Its format notes:

- N01 of that review — not repaired (untouched text): restated as N01.
- N02 of that review — not repaired: restated as N02.
- N03 of that review — not repaired: restated as N03.
- N04 of that review — not repaired: restated as N04.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| `absIndecCount_eq_of_degree` (the one theorem of `Suggested.lean`; the description says its statement does not change) | r=0; r=1, any genus; r=2 on ℙ¹ | r=0: zero sheaf not indecomposable, 0=0; r=1: `#Pic⁰_X(k)` for every d; r=2, g=0: 0=0 by splitting | holds in the cases tried; none |
| Title "187" against the description's own counts | sums | 107 + 33 = 140 citations; 140 + 47 closed by the consumer's statements = 187 | agree; none |
| Description: "51 README files and fifteen Lean files" | recount of the files changed against the merge base `5cf9e1b` | 66 files: 51 `README.md`, 15 `Suggested.lean`, in 51 folders, none outside `TauCetiRoadmap/` | agree; none |
| Description on this folder: suppliers, sections, Lean removals | headings and declarations against the merge base; grep of the README | headings added: §7.4, §10.6, three `From` subsections (MacdonaldParkingFunctions, LanglandsParameterStacks, ArithmeticGaloisRepresentations); declarations removed: `bundleDegree`, `nilpotent_matrix_count`; `gap:` tokens 0, "must provide" 0 | all five headings, both removals and the absence of gaps are stated; none |
| Description: "§§7.1 and 7.3, the Layer 7 dependencies, the supplier contract and Scope and ownership cite it" (§3.20) | README lines citing §3.20 | lines 991 (§7.1), 1029 (§7.3), 1078 (dependencies), 1571 (contract), 1502 (scope): five places, as listed | agree; none |
| Description: the pinned Tau Ceti declarations of §§0.2, 0.3, 1.4 and the route of §1.5 | the names opened at the pin | `vectorBundleDegree` (`VectorBundle/Degree.lean`), `normalizedResidue`, `differentialResidue` (`Place/RatFunc/NormalizedResidue.lean`), `TauCeti.nilpotent_matrix_count` (`Matrix/Nilpotent/Card.lean`), `RingHom.natCard_isNilpotent_div_natCard_units` (`Matrix/Nilpotent/Ratio.lean`): all present; *In Tau Ceti:* lines at 78, 143, 205; §1.5 route at 219 | agree; none |

The rows for untouched statements stand as in the previous review, of `05a3627`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§7.1, 7.3 (untouched; the description's subject) | EndoscopicTransferAndUnitaryTraceComparison §3.20 | yes, at this head (README line 1708, added by this pull request) | yes | stack of coherent canonical Higgs sheaves, locally free open, identification with the Hitchin stack of §3.6 when the characteristic does not divide r!; that roadmap's consumer list (line 5740) names this roadmap |

No section changed, so no changed section cites another roadmap.

- Changed passages: none; `git diff 05a3627 HEAD` on the folder is empty.
- Title and description: read from the live text in full (beyond the cut of the quoted copy): the bullet on gap fixed-source-good-lines with the two derived contracts and the two stated by §§7.4 and 10.6, the paragraph on this folder (degree of §0.2, residues of §0.3, nilpotent count of §1.4, route of §1.5, the two dropped declarations, the Tau Ceti contract naming `vectorBundleDegree` and `vectorBundleDegree_eq_eulerDegree_toInvertible`), the note on the merged pull request that also edited this folder, the New units list (§3.20 under EndoscopicTransferAndUnitaryTraceComparison) and the line naming the other open pull request that changes it. No sentence contradicts the head; no change to this folder is left unstated.
- Record: against the merge base no layer is removed, retitled or added; no heading is removed, five are added.
- Seeded sample: none of the 15 targets lies in a changed passage; they stand as verified in the earlier reviews.
- Automatic checks: all passed on this head in the worker's run.
- Dependency check: `depcheck: 42 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, the `sorry` of `absIndecCount_eq_of_degree` (line 84). The elaborated signatures of the three declarations show no lost binder.
- Merge with main: a trial merge of this head with main reports no conflict in this folder.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems, SymmetricFunctions and GlobalShtukasAndFunctionFieldLanglands as in the previous reviews; nothing shared. One other open pull request changes this folder (a marking of core roadmaps), merges cleanly with this one, and is named in the description. Two-adder note: the ids that this pull request and other open pull requests both add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11) are not cited by this roadmap; the second to merge renumbers its addition and its citations, as the description says.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share S16, as in the previous reviews; the change adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements; Layers 7–8 give the Mozgovoy–Schiffmann Higgs count (MS14, 2014), Layer 10 Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §§1, 6.

Scope: mainstream mathematics — Schiffmann, Annals of Mathematics 183 (2016), read from the article's first page; Mellit, Duke Mathematical Journal 167 (2018) and Inventiones mathematicae 221 (2020), and Mozgovoy–Schiffmann, Compositio Mathematica 156 (2020), from the Crossref records. Algebraic geometry; no cited author is the pull request's author; the pinned library has the bundle degree and nilpotent count.

## Not verifiable

- KING94, MFK94, M20 (published pages), FH58, SPR66, HES81: cited by locator only, as in the previous reviews.
- The description's counts for the other folders ("106 new units in 27 supplier roadmaps", "29 consumer roadmaps", the 107, 33 and 47 behind the title) were not recounted unit by unit; only that the sums agree with the title, and the file counts, were checked.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
