# Review of KloostermanSheavesAndBesselIsocrystals (pull request #5289 at 8d7f2ad)

**Verdict:** accepted

**Summary.** An incremental re-review of the 41 lines changed since `e8a2a56`, with the pull request's title and description read against this head. Accepted, with no finding: §§6.3–6.4 now reach the bound of the `p`-adic breaks by the formal slope through PadicDifferentialEquationsAndRigidCohomology §RD.6.99 after the unit rescaling `y = ux`, the rescaling argument is correct as written (recomputed for `SL₂`, `SL₃`, `B₂`, `G₂`, `E₈`), the hypotheses of §RD.6.99 are met with `F = ℚ(π)`, and the formal-slope contract and its token are gone from every place that named them. There are three small corrections (one in the description, two in untouched text) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The description's table of declarations that are not closed lists two of this roadmap's five remaining declarations against PadicDifferentialEquationsAndRigidCohomology

Under "Declarations that are not closed" the description says "These 19 stay declared, with token, uses and contract untouched" and gives two rows for this roadmap (`log-newton-semicontinuity`, `toric-exponential-sum-ordinarity`). At this head the README also keeps `gap:arithmetic-d-module-operations`, `gap:companion-monodromy` and `gap:toric-exponential-sum-hodge-bound` against the same supplier (the last is named only inside the reason of another row), and four more against other suppliers (C02). A reader of the table takes the two rows for the whole of what this roadmap still declares there.

A sentence after the table would do: "KloostermanSheavesAndBesselIsocrystals also keeps `arithmetic-d-module-operations`, `companion-monodromy` and `toric-exponential-sum-hodge-bound` against PadicDifferentialEquationsAndRigidCohomology, unchanged and with no unit written for them." The rest of the description agrees with this folder at this head: the title's 34 is 32 citations plus 2 statements in a consumer, the table of new units gives §RD.3.54 and §RD.6.99 (with the rescaling) for this roadmap, and the one contract that stays declared with an appended sentence is no longer this roadmap's.

## C02 — Untouched text: nine supplier gaps are inherited from `main`

The README still declares `gap:relative-level-geometry` and `gap:equal-characteristic-central-sheaves` (GlobalShtukasAndFunctionFieldLanglands Layers 0–1); `gap:arithmetic-d-module-operations`, `gap:log-newton-semicontinuity`, `gap:companion-monodromy`, `gap:toric-exponential-sum-hodge-bound` and `gap:toric-exponential-sum-ordinarity` (PadicDifferentialEquationsAndRigidCohomology Layers RD.3, RD.5, RD.6); `gap:principal-sl2-subgroups` (ReductiveGroups Layer 7); `gap:critical-center-rational-forms` (AffineLieAlgebras A7–A8). Each closes as the two closed here did: state it as a new section at the end of the layer its contract names and cite it, or state it in this roadmap when it is special to it. Not blocking.

## C03 — Untouched text: the first page of [Wan93] differs from the same entry in KloostermanMomentsAndPotentialAutomorphy

References (line 2681) gives Ann. of Math. 137 (1993), 247–293; KloostermanMomentsAndPotentialAutomorphy (References, entry Wan93) gives 249–293 for the same article. One is wrong; I did not open the journal's listing.

## N01 — The contract bullet for §RD.3.54 (line 2544) stands among the gap contracts, away from the RD.3 bullet (line 2507) that lists the other RD.3 sections used

Moving it beside that bullet would let a reader find it there.

## N02 — Untouched text: in the §1.22 contract bullet (line 2458) `N` names a level, while the Conventions reserve `N` for the principal nilpotent

"Of some level" would avoid the clash.

## Previous findings

The previous report (of `e8a2a56`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: §6.3 now derives `E = u·E′` and the coordinate `y = ux`, cites §RD.6.99 with `F = ℚ(π)`; §6.4, the Layer 6 Dependencies and the RD.6 contract bullet cite it; the contract, its token and the scope words are removed.
- C02 — not repaired (not blocking): nine inherited gap tokens remain; raised again as C02.
- C03 — not repaired: line 2681 still reads 247–293; raised again as C03.
- N01 — not repaired: the §RD.3.54 bullet is at line 2544; raised again as N01.
- N02 — not repaired: line 2458 still reads "of level `N`"; raised again as N02.

## Verified sound

| Statement | Instances tried | Values on the README side | Values on the source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| §6.3, degree of `u = φ_0 ∏ φ_i^{a_i}` | `A₁`, `A₂`, `B₂`, `G₂`, `E₈` | `1 + Σ a_i = h` | `1+1 = 2`; `1+2 = 3`; `1+(1+2) = 4`; `1+(3+2) = 6`; `1+29 = 30` | Agree; none |
| §6.3, `u` spans the degree-`h` `T`-invariants | Weights `−θ, α_1, …, α_r`; monomial `φ_0^{m_0} ∏ φ_i^{m_i}` | Invariants are the powers of `u` | `Σ m_i α_i = m_0 θ` forces `m_i = m_0 a_i`; degree `m_0 h` | Agree; none |
| §6.3, `P̌_h(N + xE)` linear in `E` | Principal grading: `N` of degree 1, `E` of degree `−(h−1)`; `SL₃`, `E = cE₃₁` | Linear | `a − (h−1)b = 0`, `a + b = h` gives `b = 1`; `SL₃`: `det(t − N − xcE₃₁) = t³ − xc` | Agree; none |
| §6.3, `E = u·E′` and `y = ux` | `SL₂`, `φ = (a, b)` units | `[[0,1],[π²ab·x,0]] dx/x` becomes `[[0,1],[π²y,0]] dy/y` | `dx/x = dy/y`, `xE = yE′`; entries in `ℚ(π)(y)` | Agree; none |
| §6.3, unit needed | `d + πu dx` with `\|u\| = 1`; `d + pπ dx` | Break 1 after `y = ux`, as `d + π dy` | Second: formal slope 1, break 0, so `\|u\| = 1` is used; §0.2 gives it over `R` | Hypothesis present; none |
| §RD.6.99 hypotheses against the rescaled connection | `F = ℚ(π)`; poles; solvability | `π^{p−1} = −p`: algebraic; matrix `(N + y(−π)^h E′)/y`, poles at `0, ∞`; Frobenius (§4.1) | `F` algebraic over `ℚ`; no pole with `\|z_0\| > 1`; solvable at 1 | Met; none |
| §6.3, irregularity bound | `G₂`: `dim 14`, `h = 6`; `SL₃`: `8`, `3` | `14/6 < 3`, so `≤ 2 = r`; `8/3 < 3`, so `≤ 2` | XZ line 2436: `rank Ad / h = r(h+1)/h < r + 1` | Agree; none |
| §6.4, Swan conductor of the standard object | `SL₃`, `SL₅` | Breaks `≤ 1/3`, `≤ 1/5`; sum `≤ 1`, an integer, nonzero: `1` | §RD.6.99 on the standard representation after the same rescaling; §RD.6.52 | Agree; none |
| §6.3 locators | Xu–Zhu (4.3.2.1); proof of Lemma 4.5.5 | p. 47; p. 52, citing Baldassarri | XZ line 2196 on printed p. 47 (pushforward by scaling); XZ lines 2432–2437 on p. 52 | Agree; none |
| Removal of the formal-slope contract | Token and name at this head | Token: 0 occurrences; "Baldassarri": line 1293 (credit) and References | Supplier's consumer line: §RD.6.99 used in §§6.3–6.4 | Consistent; none |
| Description against the head (C01) | Gap tokens of the README | 9 distinct tokens, 5 against PadicDifferentialEquationsAndRigidCohomology | Table rows for this roadmap: 2 | Differ; C01 |
| Description counts | Units, suppliers, files | 35 units, 12 suppliers, 24 READMEs, 3 Lean files | Table sums to 35 in 12 rows; diff against the base: 27 files, 24 READMEs | Agree; none |

The rows of the previous review for untouched statements stand as in the previous review, of `e8a2a56`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.3 | PadicDifferentialEquationsAndRigidCohomology §RD.6.99 | yes, added by this pull request at the end of Layer RD.6 | yes: every break at most the largest formal slope, for coefficients in `F` algebraic over `ℚ`, solvable at 1 | used with `F = ℚ(π)` after `y = ux` |
| §6.3 | PadicDifferentialEquationsAndRigidCohomology §§RD.1.17–RD.1.19 | yes | yes: highest break, break decomposition, break multiset | unchanged citation |
| §6.3 | PadicDifferentialEquationsAndRigidCohomology §RD.6.52 | yes | yes: irregularity equals Swan conductor | unchanged citation |
| §6.3 | McKaySkewGroup §§0.1–0.2 | yes | yes: finite subgroups of `SL₂(ℂ)` and their classification | unchanged citation |
| §6.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.99 | yes | yes, as for §6.3, on the standard representation | — |
| §6.4 | PadicDifferentialEquationsAndRigidCohomology §§RD.1.17–RD.1.19, RD.6.52 | yes | yes | unchanged citation |
| §6.4 | KloostermanMomentsAndPotentialAutomorphy §§1.1, 1.3 | yes | yes: normalized Kloosterman sheaves and their monodromy groups | as a check only; unchanged |
| Layer 6 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.6.99 | yes | yes | added to the list |
| Exact supplier contracts (RD.6 bullet) | PadicDifferentialEquationsAndRigidCohomology §RD.6.99 | yes | yes: the bullet's wording is the section's main instance | — |

- Source locators checked against the text: 2 (Xu–Zhu (4.3.2.1), p. 47; proof of Lemma 4.5.5 with (4.5.5.1), p. 52).
- Cross-roadmap citations resolved at this head: PadicDifferentialEquationsAndRigidCohomology §§RD.1.17, RD.1.18, RD.1.19, RD.6.52, RD.6.52a, RD.6.99 and its consumer line naming this roadmap; McKaySkewGroup §§0.1, 0.2 and KloostermanMomentsAndPotentialAutomorphy §§1.1, 1.3 on `main`. No library declaration is involved (no Lean change).
- Merge base against head: no layer, item, heading or Lean declaration removed, retitled or added.
- Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged) gives four `sorry` warnings (lines 68, 135, 147, 160) and nothing else.
- Seeded sample: none of the fifteen targets lies in changed text; §§6.5–6.6 no longer name the removed contract and are unaffected in statement. The changed §§6.3–6.4 were checked instead (rows above).
- Overlaps: the conflicts of the two tree-wide open pull requests with this one lie in other folders; the third merges cleanly with this folder, and the description's merge-order paragraph names it. The one id two pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3) is not cited by this roadmap.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomology; the one object the change touches, the bound of boundary breaks by formal slopes (§RD.6.99), is owned by PadicDifferentialEquationsAndRigidCohomology and cited here; nothing else shared.

Source independence: changed passages only; 2 passages compared with 1 source (the §6.3 route with Xu–Zhu §4.3.2 and the proof of Lemma 4.5.5), none shared beyond standard terms: the rescaling argument is the roadmap's own and is not in the source; largest share Xu–Zhu; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 3–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals for the Kloosterman sheaves of Heinloth–Ngô–Yun (2013), with Zhu's (2016) identification of the Frenkel–Gross (2009) connection; the changed §§6.3–6.4 are Xu–Zhu's monodromy theorem. From the README overview and Xu–Zhu §§4.3, 4.5.

## Not verifiable

- André, Proposition 3.2 (the source of §RD.6.99): not in this roadmap's manifest; §§6.3–6.4 rest on §RD.6.99 as stated.
- [Wan93]: the journal's listing was not opened; C03 rests on the disagreement of the two READMEs.
- The description past the cut of the quoted copy: outside this check, except that it was searched for the names of this roadmap's remaining gaps (C01).

## Source issues

- **Misprint** in XZ at the proof of Lemma 4.5.5, p. 53: the source indexes the adjoint decomposition as `S^{2ℓ_i}` with `ℓ_i + 1` the exponents; it should be `S^{2e_i}` over the exponents `e_i` (for `SL₃`: `3 + 5 = 8`, not `1 + 3`); affects nothing.

## For the human reviewers

- none
