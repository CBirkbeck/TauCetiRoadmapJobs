# Review of KloostermanSheavesAndBesselIsocrystals (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `4afc439`, so this round reads the pull request's title and description against the head. Accepted, with no finding: the title's count of 55, the description's totals, its row for this roadmap in the table of new units and its two rows for this roadmap among the declarations that stay all agree with the head. Two format notes are carried over, none blocking; nothing is left for a human to decide.

## N01 — The contract bullet for §RD.3.54 (line 2544) stands after the Xu–Zhu Proposition 2.9.4 contract, away from the RD.3 bullet that lists the other RD.3 sections used

Moving it beside that bullet would let a reader find it there.

## N02 — In the §1.22 contract bullet (line 2458) `N` names a level, while the Conventions reserve `N` for the principal nilpotent

"Of some level" would avoid the clash.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `4afc439`) had no finding; its format notes are accounted for here.

- N01 — not repaired: the §RD.3.54 bullet is still at line 2544, after the Xu–Zhu Proposition 2.9.4 contract; raised again as N01.
- N02 — not repaired: line 2458 still reads "of level `N` modulo a central lattice `Ξ`"; raised again as N02.

## Verified sound

| Statement | Instances tried | Values on the README or description side | Values on the head, source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| Description: title's 55 | Its own bullets of closed declarations | 55 | 35 + 2 + 4 + 6 + 4 + 1 + 2 + 1 = 55 (the last 1 is AutomorphicCongruences, new since `4afc439`) | Agree; none |
| Description: "35 new units in 12 supplier roadmaps" | Rows of its table | 35 in 12 | 11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1 = 35; 12 rows | Agree; none |
| Description: files changed | Diff against the base | 24 READMEs; 5 `Suggested.lean` named, then AutomorphicCongruences' "as well" | 30 files in 24 folders: 24 `README.md`, 6 `Suggested.lean`, in the six folders it names; none outside `TauCetiRoadmap/` | Agree; none |
| Description, table of new units: this roadmap uses §RD.3.54 and §RD.6.99 "after a unit rescaling" over `ℚ(π)` | §6.3 route; `SL₂`, `SL₃`, `G₂` | `u` of degree `1 + Σ a_i = h`, `|u| = 1`, `y = ux`, `F = ℚ(π)` | Degrees `1+1 = 2`, `1+2 = 3`, `1+5 = 6`, each `h`; §RD.6.99 takes `F ⊆ K` algebraic over `ℚ`; both headings present in the supplier | Agree; none |
| §6.3 irregularity bound through §RD.6.99 (cited by the description's row) | `SL₂` (`r = 1`, `h = 2`), `G₂` (`r = 2`, `h = 6`) | `dim(Lie H)/h = r + r/h < r + 1` | `3/2 < 2`, so at most 1; `14/6 = 2 + 1/3 < 3`, so at most 2 | Agree; none |
| Description: this roadmap's two declarations that stay | Tokens in the README | `log-newton-semicontinuity`, `toric-exponential-sum-ordinarity` stay | 7 and 5 occurrences at this head; the two closed tokens (`dense-convergence-detection`, `formal-slope-comparison`) have 0 | Agree; none |
| Change against the base as the description implies it (a revision, citations only) | Diff of the folder against the merge base | No section, layer or Lean declaration removed | 35 insertions, 29 deletions in the README; 0 headings and 0 declarations removed or added; 12 layers kept | Agree; none |

The rows of the previous review for untouched statements stand as in the previous review, of `4afc439`.

No section of the folder changed, so the table of supplier citations of changed sections has no row:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (none changed) | — | — | — | the nine rows of the review of `4afc439` stand; the supplier's folder is unchanged since |

- Source locators checked against the text: 0 new (no passage changed; the fifteen sampled targets lie in untouched text that earlier reviews read).
- Library declarations opened: 0 new; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved at this head: PadicDifferentialEquationsAndRigidCohomology §RD.3.54 and §RD.6.99 (headings present, §RD.6.99 read in full); that folder has no change since `4afc439`.
- Files changed outside the folder since `4afc439`: six, in AdicCoefficientsAndComparisonsPartII, AutomorphicCongruences, CohomologyComparisonsPartII and EnriquesSurfacesAndIntegralNonexistence; this README cites none of these four roadmaps (0 occurrences), and each has a review of its own.
- Changes outside the roadmap folders the pull request names as its own: none.
- Dependency check: `depcheck: 29 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; nine supplier declarations inherited from `main` (D01). `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 68, 135, 147, 160) and nothing else.
- Overlaps: the one other open pull request that changes this roadmap merges cleanly; no cited id is dropped; the id three pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3) is not cited by this roadmap: the second to merge renumbers its addition and its citations.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomology; the change adds no object, nothing shared.

Source independence: changed passages only; 0 passages changed since `4afc439`, so none compared; largest share Xu–Zhu; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 3–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals for the Kloosterman sheaves of Heinloth–Ngô–Yun (2013), with Zhu's (2016) identification of the Frenkel–Gross (2009) connection; §§6.3–6.4 are Xu–Zhu's monodromy theorem. From the README overview and Xu–Zhu §§4.3, 4.5.

## Not verifiable

- The description as available to this review is cut inside the table of declarations that stay: "These 17 stay declared" could be counted only up to the cut (10 full rows), and whatever follows, including any word on this roadmap's other seven inherited declarations or on the corrected page range of the [Wan93] reference (249–293), was not read.
- The description's "Citations in 13 consumer roadmaps" was not recounted consumer by consumer; the totals above were.
- What the description says of the other folders' mathematics belongs to their own reviews and was not checked here.

## Source issues

- none

## For the human reviewers

- none
