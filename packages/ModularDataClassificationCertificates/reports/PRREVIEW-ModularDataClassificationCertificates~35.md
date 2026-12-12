# Review of ModularDataClassificationCertificates (pull request #5442 at cccde23)

**Verdict:** accepted

**Summary.** An incremental re-review, this round of the pull request's title and description: the folder has not changed since the head read before (`3460ee3`), and its change against `main` is still the one paragraph break in the *Needs:* paragraph of 2.1. This head is accepted. What the description says about this folder is true of the head; one opening sentence of the description is contradicted by the pull request's own change to another folder (one small correction, not blocking). No findings and no format notes. One point is left for the human reviewers: the source cited most was not reread.

## C01 — The description's opening says no statement changes outside four roadmaps, but the pull request restates a theorem of ModularCurves

A reader who stops at the first paragraph takes the change to `ModularCurves` to be a paragraph break only. The sentence is: "Outside `GenusOneCurvesAndJacobians`, one Check of `DefectOfValuedFields` […], one page number of `PolyaUrnsAndExchangeableSequences` and one supplier contract of `AdditivePolynomialsAndWoundUnipotentGroups`, no statement, hypothesis, source locator or Check changes". At this head the diff of `TauCetiRoadmap/ModularCurves/Suggested.lean` against `main` changes the signature of `smoothOfRelativeDimension_one_yOne_structureMap`: `[NeZero N]` becomes an instance argument and the `letI : NeZero N := ⟨by omega⟩` line leaves the statement. The description says so itself in its paragraph "Three changes are not about cycles" (and that the two forms are equivalent, which is right: `4 ≤ N` gives `N ≠ 0`), so only the opening sentence is out of date.

The smallest repair is to add the exception there, for instance: "… one supplier contract of `AdditivePolynomialsAndWoundUnipotentGroups` and the binder form of one theorem of `ModularCurves`' `Suggested.lean`, no statement, hypothesis, source locator or Check changes". Nothing in the description's sentences on `ModularDataClassificationCertificates` needs changing.

## Previous findings

- none: the previous review (at `3460ee3`) had no findings, small corrections or format notes, and the folder is byte-identical to that head (0 changed lines).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 lift relations on the presentation cited from BraidedFusionAndModularData §3.2 (the statement the changed paragraph cites) | s=[[0,−1],[1,0]], t=[[1,1],[0,1]] | st=[[0,−1],[1,1]]; (st)²=[[−1,−1],[1,0]]; (st)³=−I; s²=−I; s⁴=I | (st)³=s², s⁴=1 hold | none |
| 2.1 symmetric-sum lemma, symmetric unitary model at level 2 | s=[[−½,√3/2],[√3/2,½]], t=diag(1,−1) | s²=I; st=[[−½,−√3/2],[√3/2,−½]], rotation by 2π/3; (st)³=I=s²; s symmetric | a symmetric model exists; consistent | none |
| Description: in §2.1 "the remark on §3.2's use of the lemma" leaves the *Needs:* paragraph | README 2.1 at `main` and at the head | main: one paragraph from "*Needs:* 1.1–1.2" to "These locators refer to v1."; head: ends at "constituent-membership hypothesis.", remark in the next paragraph | agrees | none |
| Description: "§3.2 … use of the lemma" is a consumer note, not a need | *Needs:* of §3.2 and body of 2.1 | §3.2: "*Needs:* 1.2,2.1, …"; 2.1: "consumes no §3.2 list-completeness theorem" | 3.2 → 2.1 only | none |
| Description: "In nine roadmaps on `main`" | the pull request's changed folders against `main` | 11 files in 9 folders, each with a README on `main`; none outside them | agrees | none |
| Description: no statement changes outside four roadmaps | diff of `ModularCurves/Suggested.lean`; this folder's diff | ModularCurves: one theorem signature changed (3 lines); this folder: 3 insertions, 1 deletion, no word added or removed | contradicted for ModularCurves; true for this folder | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `3460ee3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | BraidedFusionAndModularData §3.2 (main) | yes, "3.2 Projective modular action" | yes: it targets the presentation `SL₂(ℤ)=⟨s,t ∣ (st)³=s², s⁴=1⟩` that 2.1's lift relations instantiate | that folder is unchanged by this pull request |

- Source locators checked against a text this round: 0 (no locator changed; the seeded sample falls in no changed passage).
- Library declarations opened: 0 new; `Suggested.lean` is identical to `main`.
- Cross-roadmap citations resolved: 1 (BraidedFusionAndModularData §3.2 on main); the citation resolver lists none as found nowhere.
- Record: against the merge base no heading, layer, item, Check or Lean declaration is removed, renumbered or retitled.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the one note of form (a bare `import Mathlib`) is not a remark.
- Elaboration of `Suggested.lean`: nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), nothing else.
- No file changed outside the pull request's own nine roadmap folders; the other open pull requests that change this folder (#5417, #5448) merge cleanly with this head, and the description's shared-folders list names both.

Overlap check: read QuantumGroupModularData (open), HopfBraidingAndDoubles (open), BraidedFusionAndModularData (main); the third list is empty. The trace S-matrix, Verlinde formula and the SL₂(ℤ) presentation are owned by BraidedFusionAndModularData and cited here; QuantumGroupModularData owns the quantum-group specialisation and cites this roadmap's §2.1 as a consumer of hypotheses; HopfBraidingAndDoubles stays at Hopf algebras and their doubles; nothing is owned twice.

Source independence: changed passages only: 0 passages changed since `3460ee3`, so none compared this round (the one passage changed against `main` is a paragraph break with no new wording, compared with Ng–Wang–Wilson v1 in the previous review, none shared); largest share Ng–Rowell–Wen v2 (not recounted, its text not read); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the rank ≤ 12 lists of Ng–Rowell–Wen (2023); 2.2 the integral reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 2.1 uses the symmetric congruence representations of Ng–Wang–Wilson (2022); 3.3 builds on the rank-finiteness of Bruillard–Ng–Rowell–Wang (arXiv:1310.7050). Rests on the README and the Ng–Wang–Wilson text read.

## Not verifiable

- The description's counts "142 cycle groups on `main` and 131 with this change" and the title's "eleven": not recomputed; they concern the whole repository, and the invocation of the repository's reader that produced them is not given. For this folder, the one cycle (2.1 ↔ 3.2) is gone, as the table shows.
- The description's sentences on the other eight folders, apart from the `ModularCurves` diff read for C01: each folder has its own review.
- Ng–Rowell–Wen v2 locators of 2.1's paragraph: the text is not in the sources cache and was not read this round; the locators are unchanged from `main`.
- The targets of the seeded sample (1.1–1.3, 2.1–2.2, 3.1–3.3) lie in text unchanged since the previous review; not reread.

## Source issues

- none

## For the human reviewers

- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the locators, was not read; the locators into it in `TauCetiRoadmap/ModularDataClassificationCertificates/README.md` §2.1 are unchanged from `main`.
