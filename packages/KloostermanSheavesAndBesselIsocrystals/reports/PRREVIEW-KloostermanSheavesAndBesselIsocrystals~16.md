# Review of KloostermanSheavesAndBesselIsocrystals (pull request #5289 at b9c2d6d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ad44e75`, so this round reads the pull request's title and description, which did change, against this head. Accepted, with no finding: the title's count of 52, the 35 new units in 12 suppliers, the 19 declarations listed as open, the 29 files changed and everything the description says of this roadmap (two new supplier sections cited, nine declarations kept) agree with the head. Two format notes are carried over, none blocking; nothing is left for a human to decide.

## N01 — The contract bullet for §RD.3.54 (line 2544) stands among the gap contracts, away from the RD.3 bullet that lists the other RD.3 sections used

Moving it beside that bullet would let a reader find it there.

## N02 — In the §1.22 contract bullet (line 2458) `N` names a level, while the Conventions reserve `N` for the principal nilpotent

"Of some level" would avoid the clash.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `ad44e75`) had no finding; its format notes are accounted for here.

- N01 — not repaired: the §RD.3.54 bullet is still at line 2544, after the Xu–Zhu Proposition 2.9.4 contract; raised again as N01.
- N02 — not repaired: line 2458 still reads "of level `N` modulo a central lattice `Ξ`"; raised again as N02.

## Verified sound

| Statement | Instances tried | Values on the README or description side | Values on the head, source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| §6.3 (cites §RD.6.99): irregularity of `Ad` at `∞` is at most `r` | `SL₃` (`r=2`, `h=3`); `Sp₄` (`r=2`, `h=4`) | `dim(Lie H)/h = r + r/h < r + 1` | `8/3 < 3`, so `≤ 2`; `10/4 < 3`, so `≤ 2`; `dim = r(h+1)` | Agree; none |
| §4.2 (cites §RD.2.33, whose text changed since `ad44e75`) | Finite `k`, the Frobenius lift `x ↦ x^p` | Unipotent local object at `0`, `k` perfect | §RD.2.33 still covers every `k` and every lift of §RD.0.5; only its proof sketch's split of cases changed | Agree; none |
| Description: title's 52 | Its own bullets | 52 | 35 citations + 2 stated + 4 settled + 6 closed + 4 cited + 1 stated = 52 | Agree; none |
| Description: "35 gap declarations become ordinary citations: 26 … and 9" | The list in its parenthesis | 9 from `main` | 3 + 1 + 2 + 1 + 2 = 9; 35 − 9 = 26 | Agree; none |
| Description: "35 new units in 12 supplier roadmaps" | Rows of its table | 35 in 12 | 11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1 = 35; 12 rows | Agree; none |
| Description: "These 19 stay declared" | Rows of the table, by consumer | 19 | 3 + 1 + 1 + 1 + 1 + 2 + 7 + 1 + 1 + 1 = 19 | Agree; none |
| Description: files changed | Diff against the base | 24 READMEs, 5 Lean files named | 29 files: 24 `README.md`, 5 `Suggested.lean`, in the five folders it names | Agree; none |
| Description: declarations kept by this roadmap | Gap tokens of the README, base and head | 2 in the table, 7 in the closing paragraph (3 + 2 + 1 + 1); two closed by new units | Base 11 tokens, head 9; the two gone are the ones §RD.3.54 and §RD.6.99 replace; no kept contract line is in the diff | Agree; none |
| Description: "does not edit the last three roadmaps" | Diff against the base | GlobalShtukasAndFunctionFieldLanglands, ReductiveGroups, AffineLieAlgebras untouched | None of the three is among the 24 folders changed | Agree; none |
| Description: tokens left in sibling consumers | Tokens at this head | CstConjectureForDaggerVarieties 3 + 12; AdicCoefficientsAndComparisonsPartII none; ModularityAndLanglandsExtensionsPartII 2 | 15; 0; 2 distinct tokens | Agree; none |

The rows of the previous review for untouched statements stand as in the previous review, of `ad44e75`.

No section of this folder changed, so there is no table of supplier citations for this round.

- Source locators checked against the text: 0 (no passage changed; none of the fifteen sampled targets lies in a changed passage).
- Library declarations opened: none (no Lean change).
- Cross-roadmap citations resolved at this head: PadicDifferentialEquationsAndRigidCohomology §RD.3.54 and §RD.6.99 (headings present, consumer line names this roadmap's §3.4 and §§6.3–6.4) and §RD.2.33; that supplier changed since `ad44e75` only in its overview, §§RD.2.31–RD.2.33 and its scope paragraph, on which Frobenius lifts §F.6.2 covers.
- Merge base against head: no layer, item, heading or Lean declaration removed, retitled or added; 64 lines of the README differ, in 10 hunks.
- Changes outside the roadmap folders the pull request names as its own: none (24 folders changed, all named).
- Dependency check: `depcheck: 36 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; nine supplier declarations inherited from `main` (D01). `lake env lean` on `Suggested.lean` (unchanged) gives four `sorry` warnings (lines 68, 135, 147, 160) and nothing else.
- Overlaps: the conflicts of the two tree-wide open pull requests lie in other folders; the third merges cleanly; no cited id is dropped; the id three pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3) is not cited by this roadmap: the second to merge renumbers its addition and its citations.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomology; no passage changed, nothing shared.

Source independence: changed passages only; 0 passages changed, so none compared; largest share Xu–Zhu; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 3–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals for the Kloosterman sheaves of Heinloth–Ngô–Yun (2013), with Zhu's (2016) identification of the Frenkel–Gross (2009) connection; §§6.3–6.4 are Xu–Zhu's monodromy theorem. From the README overview and Xu–Zhu §§4.3, 4.5.

## Not verifiable

- The description's "Citations in 13 consumer roadmaps" was not recounted consumer by consumer; the totals above were.
- What the description says of the other folders' mathematics (its notes for review) belongs to their own reviews and was not checked here.

## Source issues

- none

## For the human reviewers

- none
