# Review of KloostermanSheavesAndBesselIsocrystals (pull request #5289 at cc53cfa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `8d7f2ad`, with the pull request's title and description read against this head. Accepted, with no finding: the one change corrects the first page of the [Wan93] reference to 249, which now agrees with the same entry in KloostermanMomentsAndPotentialAutomorphy, and the description now accounts for all nine supplier declarations this roadmap keeps. One small correction (the inherited declarations, in untouched text) and two format notes are carried over, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: nine supplier gaps are inherited from `main`

The README still declares `gap:relative-level-geometry` and `gap:equal-characteristic-central-sheaves` (GlobalShtukasAndFunctionFieldLanglands Layers 0–1); `gap:arithmetic-d-module-operations`, `gap:log-newton-semicontinuity`, `gap:companion-monodromy`, `gap:toric-exponential-sum-hodge-bound` and `gap:toric-exponential-sum-ordinarity` (PadicDifferentialEquationsAndRigidCohomology Layers RD.3, RD.5, RD.6); `gap:principal-sl2-subgroups` (ReductiveGroups Layer 7); `gap:critical-center-rational-forms` (AffineLieAlgebras A7–A8). Each closes as §RD.3.54 and §RD.6.99 did: state it as a new section at the end of the layer its contract names and cite it, or state it in this roadmap when it is special to it. The description now lists all nine as kept, with reasons for two. Not blocking.

## N01 — The contract bullet for §RD.3.54 (line 2544) stands among the gap contracts, away from the RD.3 bullet that lists the other RD.3 sections used

Moving it beside that bullet would let a reader find it there.

## N02 — Untouched text: in the §1.22 contract bullet (line 2458) `N` names a level, while the Conventions reserve `N` for the principal nilpotent

"Of some level" would avoid the clash.

## Previous findings

The previous report (of `8d7f2ad`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: the description now ends its list of open declarations with "KloostermanSheavesAndBesselIsocrystals keeps seven other declarations, with their contracts unchanged and no unit written for them", naming all seven by supplier.
- C02 — not repaired (not blocking): the nine inherited gap tokens remain; raised again as C01.
- C03 — repaired: References, line 2681, now reads "Ann. of Math. 137 (1993), 249–293", as the Wan93 entry of KloostermanMomentsAndPotentialAutomorphy does.
- N01 — not repaired: the §RD.3.54 bullet is still at line 2544; raised again as N01.
- N02 — not repaired: line 2458 still reads "of level `N`"; raised again as N02.

## Verified sound

| Statement | Instances tried | Values on the README side | Values on the source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| References, [Wan93] page range (the changed line) | The same article in KloostermanMomentsAndPotentialAutomorphy, References | 249–293 | 249–293 (entry Wan93 there) | Agree; none |
| §11.2 (cites Wan 1993): vertex determinants of the boundary simplices | `n = 1`: `{e₁, e₂, d e_z}`; `{e₁, d e_z, (−1, −1, d)}` | `±d` | `det diag(1, 1, d) = d`; `det[(1,0,0),(0,0,d),(−1,−1,d)] = d` | Agree; none |
| §11.2: volume and degree | `n = 1`, `d = 1, 2` | volume `d/2`, degree `3d` | 3 simplices of volume `d/6` each: `d/2`; `3!·d/2 = 3d` | Agree; none |
| §11.2: slopes of the quadratic hypergeometric object | `n = 1` | `1/2, 3/2, 5/2` | `d = 2`: `0, 1/2, …, 5/2`; minus `d = 1`: `0, 1, 2`; leaves `1/2, 3/2, 5/2` | Agree; none |
| Description against the head: declarations kept by this roadmap | Gap tokens of the README | 9 distinct tokens: 5, 2, 1, 1 by supplier | Table rows: 2; closing paragraph: 7 (3 + 2 + 1 + 1) | Agree; none |
| Description: title's 36 | Its own bullets | 36 | 32 citations + 2 stated in a consumer + 2 settled in a consumer | Agree; none |
| Description: "These 19 stay declared" | Rows of the table, by consumer | 19 | 5 + 1 + 1 + 1 + 1 + 2 + 5 + 1 + 1 + 1 = 19 | Agree; none |
| Description: files changed | Diff against the base | 24 READMEs, 3 Lean files | 27 files, 24 `README.md`, 3 `Suggested.lean` | Agree; none |
| Description: new units for this roadmap | §RD.3.54 and §RD.6.99 at this head | cited in §3.4 and §§6.3–6.4 | Both headings exist in the supplier; its consumer line names §3.4 and §§6.3–6.4 | Agree; none |

The rows of the previous review for untouched statements stand as in the previous review, of `8d7f2ad`.

No changed section cites another roadmap (the change is one reference entry), so there is no table of supplier citations for this round.

- Source locators checked against the text: 0 (the changed line is a page range of a paywalled article; see Not verifiable).
- Library declarations opened: none (no Lean change).
- Cross-roadmap citations resolved at this head: PadicDifferentialEquationsAndRigidCohomology §RD.3.54, §RD.6.99 and its consumer line for this roadmap (unchanged since `8d7f2ad`; the supplier's 15 changed lines lie in other sections); the Wan93 entry of KloostermanMomentsAndPotentialAutomorphy.
- Merge base against head: no layer, item, heading or Lean declaration removed, retitled or added; 64 lines of the README differ.
- Changes outside the roadmap folders the pull request names as its own: none. GlobalShtukasAndFunctionFieldLanglands, ReductiveGroups and AffineLieAlgebras are not edited, as the description says.
- Dependency check: `depcheck: 35 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged) gives four `sorry` warnings (lines 68, 135, 147, 160) and nothing else.
- Seeded sample: none of the fifteen targets lies in the changed line. Overlaps: the conflicts of the two tree-wide open pull requests lie in other folders; the third merges cleanly; the id two pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3) is not cited by this roadmap: the second to merge renumbers its addition and its citations.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomology; the change touches no object, only a reference entry that KloostermanMomentsAndPotentialAutomorphy also lists; nothing shared.

Source independence: changed passages only; 1 passage (a bibliographic entry) compared with 0 source texts, nothing to share; largest share Xu–Zhu; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 3–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals for the Kloosterman sheaves of Heinloth–Ngô–Yun (2013), with Zhu's (2016) identification of the Frenkel–Gross (2009) connection; §§6.3–6.4 are Xu–Zhu's monodromy theorem. From the README overview and Xu–Zhu §§4.3, 4.5.

## Not verifiable

- [Wan93]: the article is behind a paywall and the journal's listing was not opened; the page range rests on the agreement of the two READMEs.
- The description past the cut of the quoted copy: outside this check.

## Source issues

- none

## For the human reviewers

- none
