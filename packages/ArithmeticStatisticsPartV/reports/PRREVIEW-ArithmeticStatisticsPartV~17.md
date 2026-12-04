# Review of ArithmeticStatisticsPartV (pull request #3391 at 95402ac)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines of the README changed since `f11fdd6`, and of the pull request's title and description against this head. Accepted with no finding: the three small corrections of the previous review (the norm in which `1` is a shortest vector, the missing HeightsAndUnits contract, the duplicated reference) are repaired correctly, and the description now describes this folder's change and the pull request's size accurately. One small correction (a page range in a line the change touched) and one carried format note remain, neither blocking; nothing is left for a human to decide.

## C01 — The page range given for §9 of reference [5] is off by one page at each end

In "Secondary cubic supplier contracts" (README line 2725, the sentence whose reference number this change moved from [91] to [5]) the locator reads "§9 pp.27–36". In arXiv:1005.0672v3 the heading of §9 stands on printed page 26 and the section runs to the References on printed page 37 (ref5 lines 1679 and 2362; printed foot numbers 26 at line 1690 and 35 at line 2298). The section number finds the text, so nothing stated depends on it; "§9 pp.26–37" would be exact. The other locators of the sentence agree with the text: Theorem 27 and Remark 3 on printed page 20 (within "pp.19–20", where the derivation starts), §7 from printed page 21.

## N01 — Labels run into their numbers

Carried: `Layer2.1` at README line 1218, `Theorem27`, `Remark3` at line 2725, `Lemma2.1`, `Remark2.2` at line 1211, and many further places; a space restores them.

## Previous findings

- none — the previous report (of `f11fdd6`) had no finding. Its small corrections: C01 (description said no `Suggested.lean` changes, 64/40 lines) repaired: "It changes three `Suggested.lean` files", "the diff (21 files)"; C02 repaired: "successive-minimum witnesses for the trace-form length `(Σ_σ|σ(x)|²)^(1/2)` over all `n` embeddings, with first vector one"; C03 repaired: "From the completed HeightsAndUnits 2.1 use the basis from the minima, at the pinned Tau Ceti as `ZLattice.exists_basis_gauge_le`", and the layer's Dependencies name it; C04 repaired: entry [91] removed, its one citation now `[[5]](#ref-5)`; N01 not repaired, written again above.

## Verified sound

| Statement / target | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| New route sentence, README line 1216: every nonzero `x∈O_K` has squared trace-form length `≥ n` | AM–GM; `x = 1`; `θ⁻¹`, `θ³ = θ+1` | `Σ|σx|² ≥ n·|N x|^(2/n) ≥ n`; `1` gives `n`; `θ⁻¹`: `0.5698 + 2·1.3247 = 3.2193 > 3` | true; `1` is a shortest vector |
| Same line: "in the norm above `1` need not be shortest … `≈1.895<2`" | `θ = 1.32472`, `θ⁻¹ = 0.75488` | pair counted once: `0.5698 + 1.3247 = 1.8946`; `|1|² = 1 + 1 = 2` | true as written |
| Same line: trace-form length between the norm and `√2` times it | `r` real, `s` complex pairs | norm² `= R + S`, trace² `= R + 2S`; `R+S ≤ R+2S ≤ 2(R+S)` | true; bound transfers with constant `√2` |
| `integerLattice_largestMinimum` (`Suggested.lean` line 374), the statement the route serves | `ℚ(i)`, `ℚ(√2)`; `n = 1` | scale `|disc|^(1/2)`: 2, 2.828; largest embedding of `(1,i)`, `(1,√2)`: 1, 1.414; `n = 1` excluded by `2 ≤ n` | holds with `C = 1`; statement unchanged |
| Supplier contract, README line 2707, against `ZLattice.exists_basis_gauge_le` | declaration opened at the pin | pin: `L : Submodule ℤ E`, `[DiscreteTopology L]`, `Convex`, `∀ x ∈ B, -x ∈ B`, `Absorbent`, `n = finrank ℝ E`, `a i ∈ L`, `LinearIndependent ℝ a`; bound `max (gauge B (a j)) ((∑ i ∈ Iic j, gauge B (a i))/2)` | README sentence agrees clause by clause |
| Merged reference [5] (line 2725) | residual citations; text of ref5 | 0 occurrences of `ref-91`/`[91]` in the README, none in other roadmaps; Theorem 27 and Remark 3 on printed p.20; §7 p.21; §9 pp.26–37 | resolves; page range → C01 |
| Description against the head | diffstat from the merge base | 21 files (18 READMEs, 3 `Suggested.lean`), as "18 roadmap READMEs", "three `Suggested.lean` files", "21 files" say; folder: 1 link, route, Dependencies, contract, [91]→[5], all named in the S7 row | agrees |

The rows of the previous review for untouched statements stand as in the previous review, of `f11fdd6`.

- Source locators checked against the text: 4 (ref5: Theorem 27, Remark 3, §7, §9), 3 exact, 1 page range off (C01).
- Library declarations opened at the pin: 1 (`ZLattice.exists_basis_gauge_le`, `TauCeti/Algebra/Module/ZLattice/GaugeBasis.lean`, namespace `ZLattice`).
- Cross-roadmap citations resolved: 2 (the link to `Completed/HeightsAndUnits/README.md`, item 2.1 at its line 270; "HeightsAndUnits 2.1" in the Layer 3 Dependencies).
- Roadmap as a record: against the merge base the folder changes 14 lines of the README; no layer or item removed or retitled; the one heading removed is the bibliography entry "ref 91", merged into [5].
- Automatic checks: all passed for the folder. Dependency check: `depcheck: 22 roadmaps, 109 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. HeightsAndUnits is a completed roadmap on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartV/Suggested.lean` exits 0 with 41 `declaration uses sorry` warnings and nothing else; the file is unchanged since `f11fdd6`.
- Outside the folder: every other changed file lies in one of the 17 other roadmap folders the pull request names; no open pull request changes this roadmap and it cites no id an open pull request drops.
- Title and description: every sentence about this folder and the pull request's totals read against the head; none contradicted, no change of the folder left unstated.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartIII and AnalyticNumberTheoryPartI as in the previous review; nothing shared with the changed passages. The basis from the minima is owned by HeightsAndUnits 2.1 (completed) and realised in Tau Ceti; the largest-minimum bound is this roadmap's alone.

Source independence: changed passages only: 3 passages compared with 2 texts (the new route sentence and the reference line with ref5; the contract sentence with the docstring of the pinned declaration, whose hypotheses it lists as the mathematics forces), none shared; largest share reference [5], now 20 linked locators with the former [91]; arrangement not compared, since no layer is added, removed or reordered.

Research link: the changed route serves the lattice bound of Bhargava, Shankar, Taniguchi, Thorne, Tsimerman and Zhao (2017; ref99 Theorem 1.6), an input to the roadmap's two-torsion bounds for class groups in every degree; the roadmap's headlines are field-counting and class-group statistics after Davenport–Heilbronn and Bhargava. Rests on the README overview and ref99 §1.

## Not verifiable

- The part of the description after the cut of the quoted text (the end of "Left for a human decision" and what follows) was outside this check.
- The description's rows for the other 17 folders were read only for the totals (files, READMEs, `Suggested.lean` files); each folder has its own review.

Automatic checks set aside as false positives: the list of 20 files changed outside this folder; all lie in the 17 other roadmap folders that are this pull request's own.

## Source issues

- none

## For the human reviewers

- none
