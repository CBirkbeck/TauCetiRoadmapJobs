# Review of ArithmeticStatisticsPartV (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. Accepted with no finding: the re-pointed HeightsAndUnits link in the *Needs:* line of "Largest minimum of the integer lattice" resolves in path and anchor, the cited section supplies what the route uses, and the line's other citation, the source theorem behind the section and the pull request's text agree with the head. There are three small corrections, all in untouched text and so for a separate pull request (the weightiest: the route just above the changed line picks a successive-minimum witness that need not exist in the norm it fixes), and one format note; nothing is left for a human to decide.

## C01 — Untouched text: in the norm the section fixes, `1` need not be a shortest vector of `O_K`, so "successive-minimum witnesses with first vector one" can fail

In the route of "Largest minimum of the integer lattice" (README line 1216), read with the norm fixed at line 1214 ("The Euclidean norm counts each complex pair once"), an implementer is told to take a first-minimum witness equal to 1 that may not exist. Take `K = ℚ(θ)` with `θ³ = θ + 1`. It has discriminant −23 and `O_K = ℤ[θ]`. The unit `θ² − 1 = θ⁻¹` has real embedding 0.7549 and complex embeddings with squared absolute value `θ = 1.3247`. Its squared length is therefore `0.5698 + 1.3247 = 1.8946`, which is below `|1|² = 2`.

In the trace form `Σ_σ |σ(x)|²`, summed over all `n` embeddings, AM–GM gives `|x|² ≥ n·|N(x)|^(2/n) ≥ n = |1|²` for every nonzero integer `x`. ref99's reduced basis beginning with 1 (ref99 lines 163–169) relies on this property. The statement itself is unaffected, because the two lengths differ by a factor of at most √2. One fix would be "use successive-minimum witnesses for the trace-form length, in which 1 is a shortest nonzero vector, with first vector one". Another would keep the norm and say that 1 is a shortest vector up to a factor depending only on `n`.

## C02 — Untouched text: neither the supplier contracts nor the layer's Dependencies name HeightsAndUnits, although the *Needs:* line at README line 1218 consumes its 2.1

A reader who takes the suppliers from `## Exact supplier contracts` (README lines 2695–2737) or from `### Dependencies` (line 2670) does not learn that the basis-from-minima theorem is imported. HeightsAndUnits appears only at line 1218. That roadmap is completed, and its 2.1 is at the pinned Tau Ceti as `ZLattice.exists_basis_gauge_le` (`TauCeti/Algebra/Module/ZLattice/GaugeBasis.lean`, line 68). It is stated for a discrete `ℤ`-submodule `L` of a finite-dimensional real normed space, a convex, symmetric, absorbent `B`, and `ℝ`-independent `a i ∈ L` with `n = finrank`. Its conclusion is a `ℤ`-basis `b` of `L` with `gauge B (b j) ≤ max (gauge B (a j)) ((∑ i ≤ j, gauge B (a i)) / 2)`. A sentence "From HeightsAndUnits 2.1 use the basis from the minima, at the pinned Tau Ceti as `ZLattice.exists_basis_gauge_le`" in the supplier contracts, with the roadmap's name added to Dependencies, would close the gap.

## C03 — Untouched text: references [5] and [91] are the same work

Reference [5] (README line 2747) and reference [91] (line 2779) are both Bhargava–Shankar–Tsimerman, *On the Davenport–Heilbronn theorems and second order terms*, arXiv:1005.0672v3. One entry, carrying the published locator and a note on the manuscript pagination that [91]'s citation uses, would stop a reader from looking for a second paper.

## N01 — Labels run into their numbers

Examples are `Layer2.1` in the changed *Needs:* line (line 1218), `Theorem1.6 p.3` at line 1220 and `Lemma2.4` at line 1197, and the same pattern recurs throughout. A space restores them.

## Verified sound

| Statement / target | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| `integerLattice_largestMinimum` (`Suggested.lean`:374) | `ℚ(i)`, `ℚ(√5)`, `ℚ(∛2)` | scale `\|disc\|^(1/n)`: 2, 2.236, 4.762; largest embedding of bases `(1,i)`, `(1,(1+√5)/2)`, `(1,∛2,∛4)`: 1, 1.618, 1.587 | holds with `C=1` |
| same: exponent and degenerate cases | `ℚ(√p)`, `p≡3 (4)`; `n=1`; junk of `rpow` | `\|disc\|^(1/2)=2√p` against `\|√p\|=√p`, ratio ½ fixed, so `1/n` is sharp (ref99 line 94); `n=1` excluded; `\|disc\|≥3`, base positive | pass |
| README 1214 minima form ↔ Lean basis form | factor of 2.1; embedding against length | `max(1,(i+1)/2) ≤ n/2` absorbed in `C`; `\|σ x\| ≤` Euclidean length coordinatewise | agree |
| HeightsAndUnits 2.1 = `ZLattice.exists_basis_gauge_le` | `L=ℤ²`, sup-norm ball, `a=((1,1),(1,−1))` (index 2) | bounds: 1 and `max(1,1)=1`; `b=((1,1),(1,0))`, det −1, gauges 1, 1 | pass; matches README 1216 "independence alone does not give index one" |
| 2.1's hypotheses at this use | `O_K ⊂ ℝⁿ`, Euclidean ball, minimum witnesses | discrete; ball convex, symmetric, absorbent; witnesses `ℝ`-independent, count `n = finrank` | all hold |
| README 1216 "first vector one" (untouched) | `ℚ(θ)`, `θ³=θ+1`, disc −23 | `\|θ²−1\|²`: pairs once 1.8946 < 2 = `\|1\|²`; trace form 3.2193 > 3 = `\|1\|²` | fails in stated norm → C01 |
| ref99 locators (README 1220) | arXiv v1 text | Thm 1.6 at line 92, p.3; Thm 3.1 at line 174, p.5: largest minimum `≪ \|Disc K\|^(1/n)`, degree `n` only | match README 1214 |
| GoN citation in changed line, §§1.2–1.3, 1.3.3 | GoN README, old-numbering map | §1.2 → `ZLattice.successiveMin` (SuccessiveMinima.lean:111); §1.3.3 → `ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` (MinkowskiSecond.lean:626) | valid by the map |
| The re-pointed link | path and anchor | `Completed/HeightsAndUnits/README.md` exists; its Layer 2 heading slugs to the anchor; old path absent at `e4921d5` | pass |

- Previous review (of the roadmap at `2a99ce1`): no findings; nothing to re-check. Its untouched-text remark on [5]/[91] still holds (C03).
- Source locators checked against the text: 2 (ref99 Theorem 1.6 and Theorem 3.1, arXiv:1701.02458v1). The seeded sample (§§3.3–3.37) falls outside the change, which sits in "Arithmetic lattice and torsion inputs" (lines 1191–1300), so it was not re-verified.
- Library declarations opened at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`; the checkouts equal the manifest): `ZLattice.exists_basis_gauge_le` (GaugeBasis.lean:68), `ZLattice.successiveMin` (SuccessiveMinima.lean:111), `ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` (MinkowskiSecond.lean:626), `TauCeti.prod_max_one_add_one_div_two` (Factorial.lean:29).
- Cross-roadmap citations: both citations in the changed line resolve on main. All 11 relative link targets of the README exist, and every supplier it names is on main.
- Automatic checks: the worker's gate passed every check. Dependency check: `depcheck: 42 roadmaps, 359 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 41 `declaration uses sorry` warnings and nothing else. The pull request adds, removes or restates no declaration.
- Outside the folder: the diff outside the 18 roadmap folders this pull request names is empty. Overlaps: no other open pull request changes this roadmap; it cites no dropped id and no id defined only by an open revision; it drops no id.
- The pull request's text: the S7 row ("`ArithmeticStatisticsPartV` (1)", anchor kept and present), "changes no `Suggested.lean`" and "does not add, remove or restate any target" agree with the head for this folder. The merge-order block lists no shared order for it, which agrees with the overlaps.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartIII and AnalyticNumberTheoryPartI (scope sections on main). Nothing is shared with the changed passage: HeightsAndUnits 2.1 (completed) owns the basis from the minima, GeometryOfNumbersAndQuadraticArithmetic and Tau Ceti own the successive minima, and a search of main and the open heads finds the largest-minimum bound in no roadmap but this one.

Source independence: changed passages only: 1 passage (the *Needs:* line, README line 1218) compared with 2 texts (ref99 lines 81–118 and 161–191; HeightsAndUnits 2.1), none shared, since the line is a list of citations; largest share reference [5], 27 of 162 linked locators; arrangement not compared, since no layer or section was added, removed or reordered.

Research link: the changed citation serves the lattice bound of Bhargava, Shankar, Taniguchi, Thorne, Tsimerman and Zhao (2017; ref99 Theorem 1.6), which feeds this roadmap's two-torsion bounds in every degree. The headlines are Davenport–Heilbronn, Bhargava's quartic and quintic counts, Fouvry–Klüners and Klüners' Malle counterexample. This rests on the README overview and ref99 §1.

## Not verifiable

- Reference [99] cites the authors' manuscript of 18 February 2017 on a Kobe University page. The sources service did not accept that URL as an author's page, so arXiv:1701.02458v1 (10 January 2017) was read instead; the two cited theorems are on the cited pages there.
- The items carried from earlier reviews (reference [134], Friedman–Skoruppa, the degree-eight data of §3.30) lie outside the change and were not re-examined.
- The description's paragraph on AI assistance describes the author's process and cannot be checked against the head.

## Source issues

- **Error** in ref99 at §3, p.5 (arXiv:1701.02458v1): the source says the length from the conjugate trace pairing equals the usual length on `ℝ^r × ℂ^s`; it should say the trace pairing counts complex coordinates twice, so the lengths agree only within √2; affects nothing.

## For the human reviewers

- none
