# Review of ModularDataClassificationCertificates (pull request #4815 at d2107b7)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review of this head, which had no findings, and the title and the description's mathematical claims agree with the head. There are two small corrections, both about the description (sentences that describe only the last repair commit, and suppliers the prose does not name), no format notes, and no findings. The scope questions stay with the human reviewers.

## C01 — Two sentences of the description are true of the last repair commit only, not of the pull request

A reader who takes the description as an account of the change against main meets "Metadata is unchanged; existing proof ownership is retained" and "README alone changes; Suggested.lean, metadata, theorem signatures, hypotheses and nine omitted proofs are unchanged", which contradict its own first sentence. The pull request adds the whole folder: `README.md` (760 lines), `Suggested.lean` (205 lines, 22 declarations) and `metadata.toml` (1 line); only the last commit is README-only (12 lines, in 3.3.4 and 3.3.5). The same holds for "Suggested.lean now includes level_dvd" and "now also states": on main there is no earlier file.

The smallest change is to qualify them: "Since the previous head the README alone changed (12 lines of §§3.3.4–3.3.5); `Suggested.lean` and `metadata.toml` are as at that head", and to drop "now" where the declarations are listed.

## C02 — The description's prose names one of the roadmap's three suppliers

The prose names SubspaceTheorem §8.2 only. The README also consumes BraidedFusionAndModularData §§1.1, 2.2, 3.1–3.2 (in the Needs lines of 1.3, 2.1 and 3.2, lines 134–135, 232 and 368–369) and PivotalSpherical Layer 10 (in 1.3, line 136). PivotalSpherical is not mentioned anywhere in the description, and BraidedFusionAndModularData only in the generated dependency list, so a reader placing the roadmap in the merge order from the prose misses two edges. All three are on main.

A sentence would do: "Suppliers: BraidedFusionAndModularData §§1.1, 2.2, 3.1–3.2 (trace S, Verlinde, Gauss sums, projective relation), PivotalSpherical Layer 10 (ribbon twist), SubspaceTheorem §8.2 (unit equation)."

## Previous findings

- none: the previous report (of this same head) had no findings, small corrections or format notes; its N01 of the round before stays repaired (3.3.5: "use C_ord, the order constant of §3.3.1, as in §3.3.3").

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "uniform necessary bound C=321253732800" against 3.3.1 and `level_dvd` | product recomputed; Lean conclusion read | 2⁶·3³·5²·7·11·13·17·19·23 = 321253732800; `level_dvd` concludes `n ∣ 2^6*3^3*5^2*7*11*13*17*19*23`, `r ≤ 12` | agree | none |
| Description: "5376 divisors", "298-member budget set with maximum 18480" against 3.3.1 | divisor count; cost of the maximum | 7·4·3·2⁶ = 5376; 18480 = 2⁴·3·5·7·11, cost 2+0+2+3+5 = 12 ≤ 12; table row r=12 reads 298, 18480 | agree | none |
| Description: fibre bound `r^r C^(r−1)`, total `(H+1)^(r³) r^r C^(r−1)` against 3.3.3 | r = 1; r = 2 | r=1: per key 1, total H+1; r=2: per key 4·C, total (H+1)⁸·4·C; README has the same expressions with C_ord | agree | none |
| Description: "Nine native proofs remain omitted"; names `level_dvd`, `finite_s_matrices_of_fusion_key`, `fusion_bound_of_prime_support`, `fusion_bound_of_finite_dimensions` | elaboration at this head | nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), no other message; all four names declared; `F.ncard ≤ r ^ r` in the third | agree | none |
| Description: "README alone changes" | last commit against its parent; folder against main | last commit: README, 6 insertions, 6 deletions; against main: 3 files, 966 insertions | true of the last commit only | C01 |
| Description: suppliers | Needs lines of 1.3, 2.1, 3.2, 3.3.5 against main | BraidedFusionAndModularData §§1.1, 2.2, 3.1, 3.2 present on main; PivotalSpherical "Layer 10: balanced, ribbon and the centre" present; SubspaceTheorem §8.2 and `finite_setOf_sum_unit_eq_one` present | prose names the third only | C02 |

The rows for the untouched statements stand as in the previous review, of `d2107b7`.

- Source locators: the folder did not change, so none was added or altered; none reread this round.
- Library and roadmaps opened: SubspaceTheorem README §8.2 and `finite_setOf_sum_unit_eq_one` in its `Suggested.lean`; the headings of BraidedFusionAndModularData §§1.1, 2.2, 3.1, 3.2 and of PivotalSpherical Layer 10, all on main.
- Cross-roadmap citations resolved: 3 roadmaps, 6 sections, all found; no changed section cites another roadmap, so no citation table is due.
- Elaboration: `Suggested.lean` elaborated at this head, nine `sorry` warnings and nothing else.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the folder.
- Pull request text: title equals the README's title; the description says the pull request adds the roadmap; 30 sentences read against the head, two remarks (C01, C02), no sentence of mathematics contradicted.
- Overlap check: read BraidedFusionAndModularData, SubspaceTheorem, PivotalSpherical; the categorical S-matrix, Verlinde formula, Gauss sums and projective relation are owned by BraidedFusionAndModularData and cited; the ribbon twist by PivotalSpherical Layer 10 and cited; unit-equation finiteness by SubspaceTheorem §8.2 and cited; numerical admissibility, the fibre count and the fixed-field reduction are this roadmap's.
- Source independence: changed passages only: 0 changed passages, so none compared; largest share Ng–Rowell–Wen, about 90 of 130 locators; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023); 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 3.3.5 transfers the S-unit argument of Bruillard–Ng–Rowell–Wang (2016, rank-finiteness) with Evertse (1984) to numerical data; rests on the README and the four texts read.

## Not verifiable

- Ng–Rowell–Wen, arXiv:2308.09670v2: not reread this round; the folder is unchanged.
- EGNO Proposition 8.13.8 and Nobs–Wolfart: not read, as before.
- The description's glosses of Bruillard–Ng–Rowell–Wang Proposition 4.3 (a count of solutions) and Question 4.6 (an explicit dimension bound): that text was not opened this round; the README cites both locators without the glosses.
- That hosted CI passed at this head, as the description says: not checked; the file was elaborated locally instead.

## Source issues

- none

## For the human reviewers

- Scope: the lists of Layer 3 come from a computer search; Ng–Rowell–Wen v2 is an arXiv preprint of several hundred pages, mostly tables, and was not reread.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe its tables. The preprint's licence was not examined.
- Scope: 3.3.1 (level bound, budget table), 3.3.3 (fibre count) and 3.3.5 (numerical S-unit reduction) are the roadmap's own derivations; no cited source states them for numerical data. They were recomputed.
- Scope: 2.1 owns irreducibility and invariance of the selected Weil models, which its source takes from Nobs–Wolfart; that text was not read.
- Scope: the authorship line at the end of the README and the description name machine assistance in drafting and source review.
- Not tested: the wording and the arrangement of the README were not compared with Ng–Rowell–Wen, the source with the largest share of the locators.
