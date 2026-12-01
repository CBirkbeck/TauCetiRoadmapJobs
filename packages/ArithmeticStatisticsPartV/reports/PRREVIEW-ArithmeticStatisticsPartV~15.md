# Review of ArithmeticStatisticsPartV (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. Accepted with no finding: the one changed line re-points the HeightsAndUnits link in the *Needs:* line of "Largest minimum of the integer lattice" to the completed roadmap, the path and the anchor resolve, the cited 2.1 supplies exactly what the route uses, and the line's other citation, the source theorem behind the section and the pull request's text agree with the head. There are three small corrections, all in untouched text and so for a separate pull request (the weightiest: the route above the changed line asks for a successive-minimum witness equal to 1 that need not exist in the norm the section fixes), and one format note; nothing is left for a human to decide.

## C01 — Untouched text: in the norm the section fixes, `1` need not be a shortest vector of `O_K`, so "successive-minimum witnesses with first vector one" can fail

In the route of "Largest minimum of the integer lattice" (README line 1216), read with the norm fixed two lines earlier ("The Euclidean norm counts each complex pair once", line 1214), an implementer is told to take a first-minimum witness equal to 1, and none need exist. Take `K = ℚ(θ)`, `θ³ = θ + 1`, of discriminant `−4·(−1)³ − 27 = −23`, with `O_K = ℤ[θ]` and `θ ≈ 1.3247`. The unit `θ⁻¹ = θ² − 1` has real embedding `0.7549`, and its complex embeddings have squared absolute value `θ = 1.3247` (the product of the three conjugates is 1). Counting the complex pair once, its squared length is `0.5698 + 1.3247 = 1.8945`, below `|1|² = 1 + 1 = 2`.

In the trace form `Σ_σ |σ(x)|²` over all `n` embeddings, AM–GM gives `|x|² ≥ n·|N(x)|^(2/n) ≥ n = |1|²` for every nonzero integer `x` (here `0.5698 + 2·1.3247 = 3.2192 > 3`), and that is the length in which ref99 takes its reduced basis beginning with 1 (ref99 lines 163–169). The stated bound is unaffected, since the two lengths differ by a factor at most √2. The smallest change: "use successive-minimum witnesses for the trace-form length, in which 1 is a shortest nonzero vector, with first vector one"; or keep the norm and say that 1 is a shortest vector up to a factor depending only on `n`.

## C02 — Untouched text: neither the supplier contracts nor the layer's Dependencies name HeightsAndUnits, although the *Needs:* line at README line 1218 consumes its 2.1

A reader who takes the suppliers from `## Exact supplier contracts` (README lines 2695–2737) or from the layer's `### Dependencies` (line 2670) does not learn that the basis-from-minima theorem is imported: line 1218 is the README's only mention of HeightsAndUnits. That roadmap is completed, and its 2.1 is in the pinned Tau Ceti as `ZLattice.exists_basis_gauge_le` (`TauCeti/Algebra/Module/ZLattice/GaugeBasis.lean`, line 68): for a discrete `ℤ`-submodule `L` of a finite-dimensional real normed space, a convex, symmetric, absorbent `B`, and `ℝ`-independent `a i ∈ L` with `n = finrank`, a `ℤ`-basis `b` of `L` with `gauge B (b j) ≤ max (gauge B (a j)) ((∑ i ≤ j, gauge B (a i)) / 2)`. One sentence in the supplier contracts ("From HeightsAndUnits 2.1 use the basis from the minima, in Tau Ceti as `ZLattice.exists_basis_gauge_le`") and the roadmap's name in Dependencies would close the gap.

## C03 — Untouched text: references [5] and [91] are the same work

Reference [5] (README line 2747) and reference [91] (line 2779) are both Bhargava–Shankar–Tsimerman, *On the Davenport–Heilbronn theorems and second order terms*, arXiv:1005.0672v3. One entry, with the published locator and a note on the manuscript pagination that [91]'s citations use, would stop a reader from looking for a second paper.

## N01 — Labels run into their numbers

`Layer2.1` in the changed *Needs:* line (line 1218), `Theorem1.6 p.3` and `Theorem3.1 p.5` at line 1220, and some seventy further places in the README; a space restores them.

## Verified sound

| Statement / target | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| `integerLattice_largestMinimum` (`Suggested.lean` line 374), the statement the changed line serves | `ℚ(i)`, `ℚ(√5)`, `ℚ(∛2)` | scale `\|disc\|^(1/n)`: 2, 2.236, `108^(1/3)=4.762`; largest embedding of `(1,i)`, `(1,(1+√5)/2)`, `(1,∛2,∛4)`: 1, 1.618, 1.587 | holds with `C=1` |
| same: sharpness and degenerate cases | `ℚ(√p)`, `p≡3 (4)`; `n=1`; `rpow` junk | any basis has an element `a+b√p`, `b≠0`, with an embedding `≥√p`; scale `2√p`; ratio ½, so `1/n` sharp; `n=1` excluded by `2≤n`; base `≥3>0` | pass |
| README 1214 (minima) ↔ Lean (basis, embeddings) | loss in 2.1; embedding vs length | `max(g_j,(Σ_{i≤j} g_i)/2) ≤ (n/2)·λ_n` for `n≥2`, absorbed in `C`; `\|σx\| ≤` Euclidean length | agree |
| HeightsAndUnits 2.1 = `ZLattice.exists_basis_gauge_le` | `L=ℤ²`, sup-norm ball, `a=((1,1),(1,−1))`, index 2 | bounds `1` and `max(1,(1+1)/2)=1`; `b=((1,1),(1,0))`, det −1, gauges 1, 1 | pass; matches README 1216 "independence alone does not give index one" |
| 2.1's hypotheses at this use | `O_K ⊂ ℝⁿ`, Euclidean ball, minimum witnesses | `O_K` discrete; ball convex, symmetric, absorbent; `n` witnesses `ℝ`-independent, `n = finrank` | all hold |
| README 1216 "first vector one" (untouched) | `ℚ(θ)`, `θ³=θ+1`, disc −23 | `\|θ⁻¹\|²`: pair once `1.8945 < 2 = \|1\|²`; trace form `3.2192 > 3 = \|1\|²` | fails in the stated norm → C01 |
| ref99 locators (README 1220) | arXiv:1701.02458v1 | Theorem 1.6 at ref99 line 92 (p.3); Theorem 3.1 at line 174 (p.5): largest minimum `≪ \|Disc K\|^(1/n)`, constant in `n` only | match README 1214 |
| GeometryOfNumbersAndQuadraticArithmetic §§1.2–1.3, 1.3.3 (same line) | its README on main, former-numbering map (lines 2956–2962) | §1.3.3 → `ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` (MinkowskiSecond.lean:626); minima → `ZLattice.successiveMin` (SuccessiveMinima.lean:111) | valid by the map |
| The re-pointed link | path and anchor, head and merge base | `Completed/HeightsAndUnits/README.md` exists; heading "Layer 2: a basis from the minima, and Bombieri–Vaaler in the sup norm" slugs to the anchor; `TauCetiRoadmap/HeightsAndUnits` absent at `e4921d5` | pass: old link was dead, new one resolves |

- Previous review (same head): no findings, so nothing to repair; its three untouched-text corrections and its format note were recomputed and still hold (C01–C03, N01).
- Source locators checked against the text: 2 (ref99 Theorem 1.6, Theorem 3.1), plus ref99 lines 158–169 for C01. The seeded sample (3.2–3.37) falls outside the changed passage and the passages it affects, so it was not re-verified.
- Library declarations opened at the pin: 3 (`ZLattice.exists_basis_gauge_le`, GaugeBasis.lean:68; `ZLattice.successiveMin`, SuccessiveMinima.lean:111; `prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume`, MinkowskiSecond.lean:626).
- Cross-roadmap citations resolved: both in the changed line; all 11 relative link targets of the README exist at the head.
- Record: merge base against head, 0 headings and 0 layers removed, retitled or added; 0 Lean declarations changed.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 359 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 41 `declaration uses sorry` warnings and nothing else.
- Outside the folder: the pull request changes 18 files, one README in each of the 18 roadmap folders it names, and nothing else. Its text for this folder (the S7 row "`ArithmeticStatisticsPartV` (1)", anchor kept and present in the archived README; "changes no `Suggested.lean`"; "does not add, remove or restate any target") agrees with the head; no open pull request changes this roadmap.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartIII and AnalyticNumberTheoryPartI; nothing shared with the changed passage. The basis from the minima is owned by HeightsAndUnits 2.1 (completed), successive minima and Minkowski's second theorem by GeometryOfNumbersAndQuadraticArithmetic and Tau Ceti, and the largest-minimum bound by this roadmap alone.

Source independence: changed passages only: 1 passage (the *Needs:* line, README line 1218) compared with 2 texts (ref99 lines 86–94 and 158–180; HeightsAndUnits 2.1), none shared, the line being a list of citations; largest share reference [5], as the previous review counted (27 of 162 linked locators); arrangement not compared, since the change adds, removes and reorders no layer.

Research link: the changed citation serves the lattice bound of Bhargava, Shankar, Taniguchi, Thorne, Tsimerman and Zhao (2017; ref99 Theorem 1.6), an input to the roadmap's two-torsion bounds for class groups in every degree; the roadmap's headlines are field-counting and class-group statistics after Davenport–Heilbronn and Bhargava. Rests on the README overview and ref99 §1.

## Not verifiable

- Reference [99] is cited in an authors' manuscript of February 2017; arXiv:1701.02458v1 was read instead, and the two cited theorems are on the cited pages there.
- The description's paragraph on how the audit was prepared describes the author's process and cannot be checked against the head.
- Ownership against open pull requests was checked for the changed passage only.

## Source issues

- **Error** in ref99 at §3, p.5 (arXiv:1701.02458v1): the source says the length from the conjugate trace pairing is the usual length on `ℝ^r × ℂ^s`; it should say the trace pairing counts each complex coordinate twice, so the two lengths agree only within √2; affects nothing.

## For the human reviewers

- none
