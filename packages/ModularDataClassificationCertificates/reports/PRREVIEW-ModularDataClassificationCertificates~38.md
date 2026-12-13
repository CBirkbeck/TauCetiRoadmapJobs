# Review of ModularDataClassificationCertificates (pull request #5442 at ba0a248)

**Verdict:** accepted

**Summary.** An incremental re-review of the pull request's title and description: the folder is byte-identical to the head read before (`cccde23`), and its change against `main` is still the one paragraph break in the *Needs:* paragraph of 2.1. This head is accepted. The description as it stands now agrees with the head, for this folder and in the sentences on the other folders that were checked; the small correction of the previous review is repaired. No findings, no small corrections and no format notes. One point is left for the human reviewers: the source cited most was not reread.

## Previous findings

- none: the previous review (at `cccde23`) had no findings and no format notes.
- C01 (small correction of that review) — repaired: the opening now excepts "one theorem of the `Suggested.lean` of `ModularCurves` that the pinned Tau Ceti proves, which is dropped", and the head's `ModularCurves/Suggested.lean` no longer states it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 lift relations on the presentation cited from BraidedFusionAndModularData §3.2 (the statement the changed paragraph cites) | s=[[0,−1],[1,0]], t=[[1,1],[0,1]] | st=[[0,−1],[1,1]]; (st)²=[[−1,−1],[1,0]]; (st)³=−I; s²=−I; s⁴=I | (st)³=s², s⁴=1 hold | none |
| Description: in §2.1 "the remark on §3.2's use of the lemma" leaves the *Needs:* paragraph | diff of the folder against `main` | 3 insertions, 1 deletion, all in README 2.1: a blank line after "constituent-membership hypothesis."; no word added or removed | agrees | none |
| Description: the remark is a consumer note, not a need | *Needs:* of §3.2 and of 2.1 | §3.2: "*Needs:* 1.2,2.1, …"; 2.1: "*Needs:* 1.1–1.2; BraidedFusionAndModularData §3.2" | edge 3.2 → 2.1 only | none |
| Description: "In nine roadmaps on `main`"; six folders with changes beyond a paragraph break | diff of the pull request against `main` | 13 files in 9 folders, none outside; EulerSystemsAndKolyvaginSystems, FiniteTensorAndExactModuleCategories and this folder: paragraph breaks only | agrees | none |
| Description: `ModularCurves` drops `smoothOfRelativeDimension_one_yOne_structureMap`, names the Tau Ceti declaration, corrects three names | head's `ModularCurves` diff; pinned Tau Ceti | theorem removed; *In Tau Ceti:* line on item 6; pin has `EllObj.smoothOfRelativeDimension_one_yOne_structureMap` (`ModularCurve/YOne/Basic.lean`), the three new names, none of the three old | agrees | none |
| Description: `AdditivePolynomialsAndWoundUnipotentGroups` has new sections 3.8, 6.7–6.9, no supplier gap, `bind₁` → `aeval` | head README and `Suggested.lean`; pinned Mathlib | headings 3.8, 6.7, 6.8, 6.9 present; 0 lines with a gap's wording; one Lean line changed; `bind₁` deprecated for `aeval` in `Algebra/MvPolynomial/Monad.lean` | agrees | none |
| Description: `PolyaUrnsAndExchangeableSequences` gives p. 30 for the "Dirichlet distributions" passage; `GenusOneCurvesAndJacobians` gains §1.6 | head READMEs | Pólya 2.3, 2.4, 3.2, 3.5: "p. 30", References "pp. 29–30", no "p. 29" alone; heading "1.6 Comparisons of model invariants" present | agrees | none |

The rows of the previous review for untouched statements stand as in the previous review, of `cccde23`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | BraidedFusionAndModularData §3.2 (main) | yes, "3.2 Projective modular action" | yes: the presentation of SL₂(ℤ) by s, t with (st)³=s², s⁴=1, which 2.1's lift relations instantiate | that folder is unchanged by this pull request |

- Source locators checked against a text this round: 0 (no locator changed since `cccde23`; the seeded sample falls in no changed passage).
- Library declarations opened at the pins: 10 Tau Ceti and 3 Mathlib names that the description cites (present), and the 3 names it says the pin lacks (absent).
- Cross-roadmap citations resolved: 1 (BraidedFusionAndModularData §3.2 on main).
- Record: against the merge base no heading, layer, item, Check or Lean declaration of this folder is removed, renumbered or retitled.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; the one note of form (a bare `import Mathlib`) is not a remark.
- Elaboration of `Suggested.lean`: nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), nothing else.
- No file changed outside the pull request's own nine roadmap folders; the other open pull requests that change this folder (#5417, #5448) merge cleanly with this head, and the description's shared-folders list names both.

Overlap check: read QuantumGroupModularData (main), HopfBraidingAndDoubles (open), BraidedFusionAndModularData (main, and its open revision); the third list is empty. The trace S-matrix, the Verlinde formula and the SL₂(ℤ) presentation are owned by BraidedFusionAndModularData and cited here; QuantumGroupModularData owns the quantum-group specialisation; HopfBraidingAndDoubles stays at Hopf algebras and their doubles; nothing is owned twice (scopes as read in the previous review; no folder text changed here since).

Source independence: changed passages only: 0 passages changed since `cccde23`, so none compared this round (the one passage changed against `main` is a paragraph break with no new wording); largest share Ng–Rowell–Wen v2 (not recounted, its text not read); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the rank ≤ 12 lists of Ng–Rowell–Wen (2023); 2.2 the integral reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 2.1 uses the symmetric congruence representations of Ng–Wang–Wilson (2022); 3.3 builds on the rank-finiteness of Bruillard–Ng–Rowell–Wang (arXiv:1310.7050). Rests on the README and the Ng–Wang–Wilson text read.

## Not verifiable

- The description's counts "142 cycle groups on `main` and 131 with this change" and the title's "eleven": not recomputed; they concern the whole repository. For this folder, the one cycle (2.1 ↔ 3.2) is gone, as the table shows.
- The description's sentences on the other eight folders beyond the rows above (the moved Checks of `DefectOfValuedFields`, the contents of `GenusOneCurvesAndJacobians` §1.6, the supplier lists of `LogCalabiYauPairs`): each folder has its own review.
- Ng–Rowell–Wen v2 locators of 2.1's paragraph: the text is not in the sources cache and was not read this round; the locators are unchanged from `main`.
- The targets of the seeded sample (1.1–1.3, 2.1–2.2, 3.1–3.3) lie in text unchanged since the previous review; not reread.

Automatic checks set aside as false positives: when the checks are run again for this folder alone, the change-outside-the-folder check reports the edits to GenusOneCurvesAndJacobians, LogCalabiYauPairs and ModularCurves as not being supplier additions; those folders are this pull request's own revisions, each with its own review, and are not changes outside the work.

## Source issues

- none

## For the human reviewers

- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the locators, was not read; the locators into it in `TauCetiRoadmap/ModularDataClassificationCertificates/README.md` §2.1 are unchanged from `main`.
