# Review of ExceptionalThetaCorrespondencesForG2 (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** An incremental re-review of 51 changed lines since `05a3627`: all of them are in the two generated files `STATUS.md` and `PROGRESS.md`, which arrived with a merge of main and are identical to main's; the README and `Suggested.lean` did not change, and neither did the supplier section they cite (AutomorphicFormsOnReductiveGroups §2.18). The title and description, which now count 174 closed declarations where they counted 154, agree with this head: I recomputed 174 closed declarations, 132 + 42, 28 consumer roadmaps, 106 new units in 27 suppliers, 51 README files and twelve Lean files. Accepted, with no finding, no small correction and five format notes (four carried from the previous review, one new); nothing is left for a human to decide.

## N01 — "its good-range bound" in §10.7 (line 1634) names something §2.18 does not have

AutomorphicFormsOnReductiveGroups §2.18 calls its constant `C_G` and never uses "good range", which is Vogan's term for a condition on the parameter of `A_𝔮(λ)`. "only after checking its bound `C_G`" would say what is meant.

## N02 — The contract sentence for §2.18 (line 1764) keeps "(LL lines 1038–1040)"

That is a position in a text extraction a reader does not hold. "LL, §8.4, proof of Lemma 8.3, pp. 24–25" is a locator a reader can follow, and is the one §2.18 itself gives.

## N03 — Untouched text: line-number locators throughout the README

Many source locators carry an extraction line number, for example "(LL line 1024)" in §10.7, and the From Tau Ceti contract (line 1696) gives library line numbers after file names, such as `GroupScheme.lean:120`. For a separate pull request: keep the theorem, section or printed page, and the declaration's name and file.

## N04 — Untouched text: twelve supplier contracts are still declared as gaps

The README keeps, as on main, twelve statements it asks of suppliers without a section to cite (schematic centralizers on ReductiveGroups; eight on SmoothRepresentationsOfLocalGroupsPartII; the ramified spin factor and the Bump–Ginzburg–Vo integral on AutomorphicLFunctionsAndLocalFactorsPartII). The description does not claim to close them. Each is closed the way §10.7's was: a new section at the end of the named supplier layer, cited here, or a section of this roadmap where the statement is special to it.

## N05 — Untouched text: §0.5 could name the pinned declarations for its split case

The pinned Tau Ceti has, in `TauCeti/Algebra/Octonion/Stabilizer.lean`, `TauCeti.Octonion.range_specialLinearAut_eq_fixingSubgroup` (the image of SL₃ is the pointwise stabilizer of F×F, over every commutative ring) and `TauCeti.Octonion.specialLinearSemidirectEquivStabilizer` (the setwise stabilizer is SL₃ ⋊ C₂, over a domain). They are statements on points, not on group schemes, and the SU₃(K/F) case is absent, so §0.5 stays as it is; an `*In Tau Ceti:*` line after its statement would tell a reader what of the split case exists. The chamber theorem that the status file reports for §0.10 is not at the pin, so §0.10 takes no such line yet.

## Previous findings

- The previous review (at `05a3627`) had no finding (no R01) and no small correction.
- N01–N04 of that review — not repaired: the passages (lines 1634, 1764, 1696, the line-number locators, the twelve declared contracts) are unchanged; repeated above as format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.10, positive chamber `s₁>s₂>|s₃|` (the changed status text reports it realised) | simple coroots (1,t,t⁻¹), (t,t⁻¹,1), (1,t,t) at s=(3,2,−1) and (3,2,1); third reflection on (1,2,3) | pairings s₂−s₃, s₁−s₂, s₂+s₃: 3,1,1 at (3,2,−1); nine values at (3,2,1): 1,2,1; 5,4,3; 9,8,7; reflection (6,−3,−2), form 50 = 50 | README Checks and the reported theorem agree | none |
| §0.5 split case (the changed status text reports it realised) | the two declarations at the pin | pointwise: any commutative ring; setwise: `[IsDomain R]`; README: F×F ⊂ O over the field F | library statements cover the README's split case on points | N05 |
| AutomorphicFormsOnReductiveGroups §2.18, cited by §10.7 | that README at `05a3627` against this head | 0 changed lines; heading at line 594; its consumers list names this roadmap | §10.7's use stands | none |
| Title and description: "closes 174", "132 … 107 … 25", "42 … by statements of the consumer" | distinct gap tokens per README, merge base `05dde72` against head | 174 dropped in 27 READMEs, 0 added (this folder 13 → 12); minus 3 named apart (one in LevelOne…, two in CountingBundles…), plus 3 untokened of GSp4NonregularModularityLifting = 174; 132 + 42 = 174; 107 + 25 = 132 | agrees | none |
| Description: "Citations in 28 consumer roadmaps" | READMEs whose declared contracts shrink | 27 by token + GSp4NonregularModularityLifting = 28 | agrees | none |
| Description: "106 new units in 27 supplier roadmaps" | the New units list, summed by roadmap | 27 roadmaps; 4+2+3+15+15+1+5+2+1+1+16+7+1+2+1+2+6+1+1+1+1+1+2+7+2+2+4 = 106 | agrees with its own list | none |
| Description: "51 README files and twelve Lean files" | diff against the merge base | 63 files: 51 README.md, 12 Suggested.lean, in 51 roadmap folders; none outside `TauCetiRoadmap/` | agrees | none |
| Description, for this folder | diff of the folder against the merge base | 8 lines (4 in, 4 out), README only; 0 headings, 0 Lean declarations removed; regular-real-unitarity cited as §2.18; no supplier added or dropped | nothing left unstated | none |
| Description: pins "`f98bd9c`, Mathlib `9a422c5`" | the manifest at this head | f98bd9c3…, 9a422c5b… | agrees | none |

The rows for the untouched statements stand as in the previous review, of `05a3627`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.7 Needs, Layer 10 Dependencies, supplier contract | AutomorphicFormsOnReductiveGroups §2.18 | yes, at this head (added by this pull request) | yes: the very-regular unitarity theorem with `C_G`, covering split G₂(ℝ) and PGSp₆(ℝ) | unchanged since `05a3627` |

- Source locators checked against the text: 0 new; the README did not change, so no seeded-sample target lies in a changed passage, and the README flags no locator as unverified.
- Library declarations opened at the pin: 2 (`range_specialLinearAut_eq_fixingSubgroup`, `specialLinearSemidirectEquivStabilizer`, both in `TauCeti/Algebra/Octonion/Stabilizer.lean`); no PGSp₆ chamber module at the pin.
- Cross-roadmap citations resolved: 1 (the table above), at this head; the citation search found none unresolved.
- Dependency check: `depcheck: 38 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed (one form note on the bare `import Mathlib`, not raised). `lake env lean` on Suggested.lean: no output, exit 0. The file declares nothing and has no `set_option`, so the `#check` comparison and the one-tactic probe have no subject.
- Record: all 11 layers of the merge-base README kept with their titles; 0 headings and 0 Lean declarations removed. `STATUS.md` and `PROGRESS.md` are identical to main's.
- Files changed outside the folder against the merge base: 50 README files and 12 Lean files, all in roadmap folders that are the pull request's own; nothing else.
- Overlaps: one other open pull request changes this roadmap (a marking of the core roadmaps) and the two merge cleanly; none drops an id this README cites or is the only definer of one; this pull request drops no id of this roadmap. Four ids that this pull request and another open one both add to a supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7; IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11) are not cited by this README; the second to merge renumbers its addition and its citations.

The description was read in its full text. Its split of the 132 citations into 107 and 25, and of the 42, was not recounted item by item; the totals were. The pull request has moved on since this head by two commits that touch AutomorphicFormsOnReductiveGroups and CrystallineCohomology only, and its description now says thirteen Lean files, which is right for that later head; the text read with this head says twelve.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII and EndoscopicTransferAndUnitaryTraceComparison; the one object the changed passages of the pull request share with this roadmap is the real unitarity bound, owned by AutomorphicFormsOnReductiveGroups §2.18 and cited by this roadmap and by LocalLanglandsCorrespondenceForG2.

Source independence: 0 passages compared with 0 sources (changed passages only; the README and the Lean file did not change); largest share GS, as at the previous review (88 of 149 locators); contents not compared, since the diff adds, removes and reorders no layer.

Research link: the local exceptional theta correspondences and Layer 10 are the inputs of Gan–Savin's proof of the local Langlands correspondence for G₂ (LL, 2023); §10.7 is the archimedean step of the globalization in LL §8.4. Rests on the README and on LL §8.4.

## Not verifiable

- HPS (waived), the infinitesimal-character correspondence that §10.7 cites: untouched text.
- Salamanca-Riba (1999), cited by the supplier's §2.18 for the classification step: not read here; it belongs to the review of AutomorphicFormsOnReductiveGroups.

## Source issues

- none

## For the human reviewers

- none
