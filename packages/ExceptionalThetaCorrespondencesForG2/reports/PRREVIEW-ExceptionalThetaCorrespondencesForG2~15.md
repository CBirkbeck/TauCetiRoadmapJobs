# Review of ExceptionalThetaCorrespondencesForG2 (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `a2703e5`, so this round reads the pull request's title and description, which changed since (154 closed declarations where they said 149, twelve Lean files where they said eight), against this head. For this folder they are right: one gap declaration (the real unitarity bound of §10.7) becomes a citation of AutomorphicFormsOnReductiveGroups §2.18, no section, layer or Lean declaration is removed, and no supplier is added or dropped; the counts I recomputed (154 closed declarations, 28 consumer roadmaps, 51 README files, twelve Lean files, the pins) agree with the head, and the list of new supplier units is the one of `a2703e5` up to one renumbering the description already follows. Accepted, with no finding, no small correction and four format notes (all carried from the previous review); nothing is left for a human to decide.

## N01 — "its good-range bound" in §10.7 (line 1634) names something §2.18 does not have

AutomorphicFormsOnReductiveGroups §2.18 calls its constant `C_G` and never uses "good range", which is Vogan's term for a condition on the parameter of `A_𝔮(λ)`. "only after checking its bound `C_G`" would say what is meant.

## N02 — The contract sentence for §2.18 (line 1764) keeps "(LL lines 1038–1040)"

That is a position in a text extraction a reader does not hold. "LL, §8.4, proof of Lemma 8.3, pp. 24–25" is a locator a reader can follow, and is the one §2.18 itself gives.

## N03 — Untouched text: line-number locators throughout the README

Many source locators carry an extraction line number, for example "(LL line 1024)" in §10.7, and the From Tau Ceti contract (line 1696) gives library line numbers after file names, such as `GroupScheme.lean:120`. For a separate pull request: keep the theorem, section or printed page, and the declaration's name and file.

## N04 — Untouched text: twelve supplier contracts are still declared as gaps

The README keeps, as on main, twelve statements it asks of suppliers without a section to cite (schematic centralizers on ReductiveGroups; eight on SmoothRepresentationsOfLocalGroupsPartII; the ramified spin factor and the Bump–Ginzburg–Vo integral on AutomorphicLFunctionsAndLocalFactorsPartII). The description does not claim to close them. Each is closed the way §10.7's was: a new section at the end of the named supplier layer, cited here, or a section of this roadmap where the statement is special to it.

## Previous findings

- The previous review (at `a2703e5`) had no finding (no R01) and no small correction.
- N01–N04 of that review — not repaired: the passages (lines 1634, 1764, 1696, the line-number locators, the twelve declared contracts) are unchanged; repeated above as format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| AutomorphicFormsOnReductiveGroups §2.18, cited by §10.7's Needs line, Layer 10's Dependencies and the supplier contract | the section's text at `a2703e5` against this head; C₃ (PGSp₆), G₂ | 0 changed lines in that README since `a2703e5`; C₃: ρ=(3,2,1), coroot of e₁+e₂ pairs to 5; G₂: highest coroot height 5 | §10.7's use (existence of C for split G₂(ℝ), PGSp₆(ℝ)) stands | none |
| Title and description: "closes 154 of these declarations", 129 citations + 25 by the consumer | distinct gap tokens per README, merge base against head | 154 tokens dropped in 27 READMEs, 0 added (this folder 13 → 12); minus 3 the description names apart, plus 3 untokened contracts of GSp4NonregularModularityLifting = 154; 129 + 25 = 154 | agrees | none |
| Description: "Citations in 28 consumer roadmaps" | READMEs whose declared contracts shrink | 27 by token + GSp4NonregularModularityLifting = 28 | agrees | none |
| Description: "106 new units in 27 supplier roadmaps" | added heading and label lines of all READMEs, `a2703e5` against this head | supplier units identical but one renumbering (AlgebraicModuliForArithmeticGeometry 7.10.3 → 7.10.5, as the description writes); two further headings are a consumer's own (PadicLocalLanglandsForGL2QpPartII §§3.4, 4.15) | the count of `a2703e5` (106 in 27) stands | none |
| Description: "51 README files and twelve Lean files" | diff against the merge base | 63 files: 51 README.md, 12 Suggested.lean, in 51 roadmap folders; none outside `TauCetiRoadmap/` | agrees | none |
| Description, for this folder | gap tokens, headings, Lean declarations, suppliers | 8 lines changed (4 in, 4 out), 0 headings, 0 declarations removed; regular-real-unitarity gone, cited as §2.18; supplier already on main's list; the New units list has §2.18 | nothing left unstated | none |
| Description: pins "`f98bd9c`, Mathlib `9a422c5`" | the manifest at this head | f98bd9c3…, 9a422c5b… | agrees | none |

The rows for the untouched statements stand as in the previous review, of `a2703e5`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.7 Needs, Layer 10 Dependencies, supplier contract | AutomorphicFormsOnReductiveGroups §2.18 | yes, at this head (added by this pull request) | yes: the very-regular unitarity theorem with `C_G`, covering split G₂(ℝ) and PGSp₆(ℝ) | its consumers list names this roadmap for §2.18; unchanged since `a2703e5` |

- Source locators checked against the text: 0 new; the folder did not change, so no seeded-sample target lies in a changed passage, and the README flags no locator as unverified.
- Library declarations opened at the pin: none new; no changed passage names one.
- Cross-roadmap citations resolved: 1 (the table above), at this head; the citation search found none unresolved.
- Dependency check: `depcheck: 30 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed (one form note on the bare `import Mathlib`, not raised). `lake env lean` on Suggested.lean: no output, exit 0. The file declares nothing and has no `set_option`, so the `#check` comparison and the one-tactic probe have no subject.
- Record: all 11 layers of the merge-base README kept with their titles; 0 headings and 0 Lean declarations removed.
- Files changed outside the folder against the merge base: 50 README files and 12 Lean files, all in roadmap folders that are the pull request's own; nothing else.
- Overlaps: one other open pull request changes this roadmap (a marking of the core roadmaps) and the two merge cleanly; none drops an id this README cites or is the only definer of one; this pull request drops no id of this roadmap. Two ids that this pull request and another open one both add to a supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

The description's split of the 129 citations into 107 of new units and 22 of sections on main was not recounted; the total was. The description was read in its full text: this roadmap appears by name only in the generated list of shared folders, and §2.18 in the list of new units and in the notes on sources.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII and EndoscopicTransferAndUnitaryTraceComparison; the one object the changed passages share is the real unitarity bound, owned by AutomorphicFormsOnReductiveGroups §2.18 and cited by this roadmap and by LocalLanglandsCorrespondenceForG2.

Source independence: 0 passages compared with 0 sources (changed passages only; the folder did not change); largest share GS, as at the previous review (88 of 149 locators); contents not compared, since the diff adds, removes and reorders no layer.

Research link: the local exceptional theta correspondences and Layer 10 are the inputs of Gan–Savin's proof of the local Langlands correspondence for G₂ (LL, 2023); §10.7 is the archimedean step of the globalization in LL §8.4. Rests on the README and on LL §8.4.

## Not verifiable

- HPS (waived), the infinitesimal-character correspondence that §10.7 cites: untouched text.
- Salamanca-Riba (1999), cited by the supplier's §2.18 for the classification step: not read here; it belongs to the review of AutomorphicFormsOnReductiveGroups.

## Source issues

- none

## For the human reviewers

- none
