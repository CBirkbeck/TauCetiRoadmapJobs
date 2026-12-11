# Review of ExceptionalThetaCorrespondencesForG2 (pull request #4856 at cd43131)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `146eab3`, so this round reads the pull request's title and description, which changed since, against this head. For this folder they are right: one gap declaration (the real unitarity bound of §10.7) becomes a citation of AutomorphicFormsOnReductiveGroups §2.18, no section, layer or Lean declaration is removed, and no supplier is added or dropped; the counts I recomputed (48 README files, seven Lean files, 23 supplier roadmaps, the pins) agree. Accepted, with no finding, no small correction and three format notes carried from the previous review; nothing is left for a human to decide.

## N01 — "its good-range bound" in §10.7 (line 1634) names something §2.18 does not have

AutomorphicFormsOnReductiveGroups §2.18 calls its constant `C_G` (equal to 5 for both groups) and never uses "good range", which is Vogan's term for a condition on the parameter of `A_𝔮(λ)`. "only after checking its bound `C_G`" would say what is meant.

## N02 — The contract sentence for §2.18 (line 1764) keeps "(LL lines 1038–1040)"

That is a position in a text extraction a reader does not hold. "LL, §8.4, proof of Lemma 8.3, p. 25" is a locator a reader can follow.

## N03 — Untouched text: line-number locators throughout the README

Many source locators carry an extraction line number, for example "(LL line 1024)" in §10.7, and the From Tau Ceti contract (line 1696) gives library line numbers after file names, such as `GroupScheme.lean:120`. For a separate pull request: keep the theorem, section or printed page, and the declaration's name and file.

## Previous findings

- The previous review (at `146eab3`) had no finding (no R01) and no small correction.
- N01–N03 of that review — not repaired: the three passages (lines 1634, 1764, 1696 and the line-number locators) are unchanged; repeated above as format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| AutomorphicFormsOnReductiveGroups §2.18, cited by §10.7's Needs line, Layer 10's Dependencies and the supplier contract | C₃ (PGSp₆), G₂, SL₂ | `C_G=max⟨ρ,α∨⟩`: C₃ ρ=(3,2,1), coroot e₁+e₂ gives 5, long coroots at most 3; G₂ coroot 2α∨+3β∨ gives 5; SL₂ gives 1, trivial module at Λ=1 excluded | existence of C as §10.7 uses it; §2.18 unchanged since `146eab3` | none |
| Description: "README files (48) and seven Lean files" | diff against main | 55 files: 48 README.md, 7 Suggested.lean, in 48 folders, all the pull request's own | agrees | none |
| Description: "82 new units in 23 supplier roadmaps" | added unit headings per README, diff against main | 23 READMEs gain unit headings; a crude count of added headings gives 85, which includes list subheadings | 23 agrees; 82 consistent, not recomputed exactly | none |
| Description: "closes 96 of these declarations", 89 citations + 7 by the consumer | distinct gap tokens per README, merge base against head | 97 dropped in 27 READMEs; 89+7=96, and the description names one more contract (gross-volume-rationality) as "not needed" | agrees | none |
| Description, for this folder | gap tokens, headings, Lean declarations, suppliers | 13 → 12 tokens (regular-real-unitarity gone, cited as §2.18); 0 headings, 0 declarations removed; supplier AutomorphicFormsOnReductiveGroups already on main's list | nothing left unstated | none |
| Description: pins "Tau Ceti `f98bd9c`, Mathlib `9a422c5`" | as at the previous review; manifest untouched by this folder's change | f98bd9c…, 9a422c5… | agrees | none |

The rows for the untouched statements stand as in the previous review, of `146eab3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.7 Needs, Layer 10 Dependencies, supplier contract | AutomorphicFormsOnReductiveGroups §2.18 | yes, at this head (added by this pull request) | yes: the very-regular unitarity theorem with `C_G`, covering split G₂(ℝ) and PGSp₆(ℝ) | its consumers list names this roadmap for §2.18 |

- Source locators checked against the text: 0 new; the folder did not change, so no seeded-sample target lies in a changed passage, and the README flags no locator as unverified.
- Library declarations opened at the pin: none new; no changed passage names one.
- Cross-roadmap citations resolved: 1 (the table above), at this head; the citation search found none unresolved.
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed (one form note on the bare `import Mathlib`, not raised). `lake env lean` on Suggested.lean: no output, exit 0. The file declares nothing, so the `#check` comparison and the one-tactic probe have no subject.
- Record: all 11 layers of the merge-base README kept with their titles; 0 headings and 0 Lean declarations removed. Against main the folder changes 8 lines of the README, all for §10.7's citation of §2.18.
- Files changed outside the folder against main: 47 README files and 7 Lean files, all in roadmap folders that are the pull request's own; nothing else.
- Overlaps: no other open pull request changes this folder, drops an id it cites, or is the only definer of one; this pull request drops no id of this roadmap. Twelve supplier gaps are inherited from main (schematic-centralizers, quasisplit-whittaker, wavefront-all-residue, steinberg-unipotent, rank-one-plancherel, prime-degree-torus-distinction, local-division-characters, isotypic-parabolic, isotypic-compact, schwartz-ext, ramified-spin-factor, bg-spin-integral); the description does not claim to close them, and each can be closed by a new section at the end of the named supplier layer or by a section of this roadmap.

The description was read as far as it is quoted to the review; its closing part (the table of new units among it) was cut and is outside this check.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII and MetaplecticAutomorphicForms; the one object the changed passages share is the real unitarity bound, owned by AutomorphicFormsOnReductiveGroups §2.18 and cited by this roadmap and by LocalLanglandsCorrespondenceForG2.

Source independence: 0 passages compared with 0 sources (changed passages only; the folder did not change); largest share GS, as at the previous review (88 of 149 locators); contents not compared, since the diff adds, removes and reorders no layer.

Research link: the local exceptional theta correspondences and Layer 10 are the inputs of Gan–Savin's proof of the local Langlands correspondence for G₂ (LL, 2023); §10.7 is the archimedean step of the globalization in LL §8.4. Rests on the README and on LL §8.4.

## Not verifiable

- HPS (waived), the infinitesimal-character correspondence that §10.7 cites: untouched text.
- Salamanca-Riba (1999), cited by the supplier's §2.18 for the classification step: not read here; it belongs to the review of AutomorphicFormsOnReductiveGroups.
- The exact count of 82 new units: the description's table of new units lies after the cut of the quoted text.

## Source issues

- none

## For the human reviewers

- none
