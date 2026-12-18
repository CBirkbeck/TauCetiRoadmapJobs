# Review of ExceptionalThetaCorrespondencesForG2 (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `86a2d65`: the folder is unchanged, and the one supplier section its change against main cites (AutomorphicFormsOnReductiveGroups §2.18) is unchanged too, although that README was edited elsewhere. This round read the pull request's title and description against this head: the figures I could recompute agree (106 new units in 27 suppliers, 29 consumer roadmaps, 51 README files and fifteen Lean files, 140 + 47 = 187), and nothing they say of this folder is contradicted. Accepted, with no finding, no small correction and five format notes carried from the previous review; one question on the count of 187, and nothing left for a human to decide.

## N01 — "its good-range bound" in §10.7 (line 1634) names something §2.18 does not have

AutomorphicFormsOnReductiveGroups §2.18 calls its constant `C_G` and never uses "good range", which is Vogan's term for a condition on the parameter of `A_𝔮(λ)`. "only after checking its bound `C_G`" would say what is meant.

## N02 — The contract sentence for §2.18 (line 1764) keeps "(LL lines 1038–1040)"

That is a position in a text extraction a reader does not hold. "LL, §8.4, proof of Lemma 8.3, pp. 24–25" is a locator a reader can follow, and is the one §2.18 itself gives.

## N03 — Untouched text: line-number locators throughout the README

Many source locators carry an extraction line number, for example "(LL line 1024)" in §10.7, and the From Tau Ceti contract (line 1696) gives library line numbers after file names, such as `GroupScheme.lean:120`. For a separate pull request: keep the theorem, section or printed page, and the declaration's name and file.

## N04 — Untouched text: twelve supplier contracts are still declared as gaps

The README keeps, as on main, twelve statements it asks of suppliers without a section to cite (schematic centralizers on ReductiveGroups; eight on SmoothRepresentationsOfLocalGroupsPartII; the ramified spin factor and the Bump–Ginzburg–Vo integral on AutomorphicLFunctionsAndLocalFactorsPartII). The description does not claim to close them. Each is closed the way §10.7's was: a new section at the end of the named supplier layer, cited here, or a section of this roadmap where the statement is special to it.

## N05 — Untouched text: §0.5 could name the pinned declarations for its split case

The pinned Tau Ceti has, in `TauCeti/Algebra/Octonion/Stabilizer.lean`, `TauCeti.Octonion.range_specialLinearAut_eq_fixingSubgroup` and `TauCeti.Octonion.specialLinearSemidirectEquivStabilizer`. They are statements on points, not on group schemes, and the SU₃(K/F) case is absent, so §0.5 stays as it is; an `*In Tau Ceti:*` line after its statement would tell a reader what of the split case exists.

## Questions for the author

- Is 187 the right count in the title and in "closes 187 of these declarations"? Counting the supplier contracts each README declares at the merge base (`5cf9e1b`) and at this head, I get 189 fewer, in 29 READMEs (183 distinct gap labels in 28 READMEs, GanGrossPrasadUnitaryGroups having 35 labels for 34 contracts, and 7 unlabelled contracts of GSp4NonregularModularityLifting). The description sets one apart as not needed (gross-volume-rationality), which gives 188. I could not itemise the description's split into 107, 33 and 47 to find the last one, so I do not know whether one declaration is set apart without being named or the total is off by one.

## Previous findings

- The previous review (at `86a2d65`) had no finding (no R01) and no small correction.
- N01–N05 of that review — not repaired: the folder did not change (lines 1634, 1764, 1696, the line-number locators, the twelve declared contracts, §0.5); repeated above as format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| AutomorphicFormsOnReductiveGroups §2.18, cited by §10.7: `C_G=max⟨ρ,α∨⟩` | type C₃ with ρ=(3,2,1); G₂ with short α, long β | C₃: coroot of e₁+e₂ pairs to 3+2=5, of 2e₁ to 3; G₂: (2α+β)∨=2α∨+3β∨, pairing 2+3=5 | `C_G=5` for both groups, as its Check says; §10.7's "there exists C" holds | none |
| §2.18 since the previous review | that README at `86a2d65` against this head | 42 lines changed, all on §2.1's Tau Ceti citations and the dropped Banach-density contract; §2.18 (line 594) and its consumers sentence: 0 | §10.7's use stands | none |
| Description: "106 new units in 27 supplier roadmaps" | the New units list, summed | 27 roadmaps; 4+2+3+15+15+1+5+2+1+1+16+7+1+2+1+2+6+1+1+1+1+1+2+7+2+2+4 = 106 | agrees | none |
| Description: "Citations in 29 consumer roadmaps" | READMEs whose declared contracts shrink, merge base against head | 28 by label + GSp4NonregularModularityLifting (19 → 12 unlabelled) = 29 | agrees | none |
| Title and description: "187", "140 … 107 … 33", "47" | contracts declared per README, merge base against head | 140+47 = 187; 107+33 = 140; recount 189 fewer contracts (183 labels + 7 unlabelled − 1 double label), 188 without the one named as not needed | within one of the recount | question above |
| Description: "51 README files and fifteen Lean files" | diff against the merge base | 66 files: 51 README.md, 15 Suggested.lean, in 51 roadmap folders; none outside `TauCetiRoadmap/` | agrees | none |
| Description, for this folder | diff of the folder against the merge base | 8 lines (4 in, 4 out), README only; 13 → 12 declared contracts; 0 headings, 0 layers, 0 Lean declarations removed; no supplier added or dropped | covered by the 107 citations of new units and by §2.18 in the New units list; nothing a reader must know is unstated | none |
| Description: "AutomorphicFormsOnReductiveGroups §2.1 cites Tau Ceti … `Suggested.lean` drops `compactFinite_dense_locallyConvex`" | that folder's change since `86a2d65` | README: the Banach-density contract replaced by `Representation.IsGFinite`, `ContRepresentation.dense_gFiniteSubmodule`; Lean file 28 lines changed | agrees | none |

The rows for the untouched statements stand as in the previous review, of `86a2d65`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.7 Needs, Layer 10 Dependencies, supplier contract | AutomorphicFormsOnReductiveGroups §2.18 | yes, at this head (added by this pull request) | yes: the very-regular unitarity theorem with `C_G`, covering split G₂(ℝ) and PGSp₆(ℝ) | unchanged since `86a2d65` |

- Source locators checked against the text: 0 new; the README did not change, so no seeded-sample target lies in a changed passage, and the README flags no locator as unverified. Venues read for the scope check: 3 (below).
- Library declarations opened at the pin: 0 new; the pins are those of the previous review.
- Cross-roadmap citations resolved: 1 (the table above), at this head; the citation search found none unresolved.
- Dependency check: `depcheck: 42 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed (one form note on the bare `import Mathlib`, not raised). `lake env lean` on Suggested.lean: no output, exit 0. The file declares nothing and has no `set_option`, so the `#check` comparison and the one-tactic probe have no subject.
- Record: all 11 layers of the merge-base README kept with their titles; 0 headings and 0 Lean declarations removed.
- Files changed outside the folder against the merge base: 50 README files and 15 Lean files, all in roadmap folders that are the pull request's own; nothing else.
- Overlaps: one other open pull request changes this roadmap (a marking of the core roadmaps) and the two merge cleanly; none drops an id this README cites or is the only definer of one; this pull request drops no id of this roadmap. Four ids that this pull request and another open one both add to a supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7; IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11) are not cited by this README; the second to merge renumbers its addition and its citations.

The description was read in its full text; its prose names this roadmap only in the generated merge-order block.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII and EndoscopicTransferAndUnitaryTraceComparison; the one object the changed passages of the pull request share with this roadmap is the real unitarity bound, owned by AutomorphicFormsOnReductiveGroups §2.18 and cited by this roadmap and by LocalLanglandsCorrespondenceForG2.

Source independence: 0 passages compared with 0 sources (changed passages only; the folder did not change); largest share GS, as at the earlier reviews (88 of 149 locators); contents not compared, since the diff adds, removes and reorders no layer.

Research link: the local exceptional theta correspondences and Layer 10 are the inputs of Gan–Savin's proof of the local Langlands correspondence for G₂ (LL, 2023); §10.7 is the archimedean step of the globalization in LL §8.4. Rests on the README and on LL §8.4.

Scope: mainstream mathematics — representation theory of p-adic groups; headlines in Gan–Savin, Invent. Math. 232 (2023), and Savin–Weissman, Compositio Math. (both venues read in LL's bibliography); LL is Forum of Mathematics, Pi 11 (2023), Cambridge University Press (its own first page). No cited author is the pull request's author; §0 rests on pinned octonion and Albert-algebra modules.

## Not verifiable

- HPS (waived), the infinitesimal-character correspondence that §10.7 cites: untouched text.
- Salamanca-Riba (1999), cited by the supplier's §2.18 for the classification step: not read here; it belongs to the review of AutomorphicFormsOnReductiveGroups.
- The description's split of 187 into 107, 33 and 47, item by item: only the totals were recounted.

## Source issues

- none

## For the human reviewers

- none
