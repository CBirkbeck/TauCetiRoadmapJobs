# Review of ModularDataClassificationCertificates (pull request #4815 at d2107b7)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review of this head, which had no findings, and the rewritten description now agrees with the head on every mathematical claim that was checked; both small corrections of the previous review are repaired. There is one small correction (a sentence of the description about Dirichlet and Selmer finiteness that corresponds to nothing in the README), no format notes and no findings. The scope questions stay with the human reviewers.

## C01 — The description's sentence on Dirichlet and Selmer finiteness describes nothing in the folder

The description says, in its account of 3.3.5, "ordinary Dirichlet or Selmer finiteness does not replace proper equation finiteness". A reader who looks for that remark in the roadmap finds nothing: neither `README.md` nor `Suggested.lean` contains the words Dirichlet or Selmer, and 3.3.5 makes no comparison with the unit theorem or with Selmer groups. What 3.3.5 does say (lines 690–699) is that the route consumes nondegenerate affine unit-equation finiteness from SubspaceTheorem §8.2 and that a bound on the number of solutions gives neither heights nor a stopping rule. The sentence is true as mathematics (finite generation of the S-units does not make the solution set of `Σ x_m = 1` finite), so nothing stated is false; it is only not a description of the change.

The smallest change is to drop the clause, or to replace it by what the head says: "the route consumes SubspaceTheorem §8.2 for nondegenerate affine unit-equation finiteness".

## Previous findings

- none: the previous report (of this same head) had no findings. Its two small corrections, both about the description, are repaired:
- C01 (previous) — repaired: the description now reads "Since the previous head, only the README changed (12 lines of sections3.3.4–3.3.5); Suggested.lean and metadata remain as at that head", and "now" is gone from the declaration list.
- C02 (previous) — repaired: the description now has "Suppliers: BraidedFusionAndModularData sections1.1, 2.2, 3.1–3.2 …, PivotalSpherical Layer10 (ribbon twist), and SubspaceTheorem section8.2 (unit-equation finiteness). All three supplier roadmaps are on main."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "uniform necessary bound C=321253732800" against 3.3.1 and `level_dvd` | product recomputed; Lean conclusion read | 2⁶·3³·5²·7·11·13·17·19·23 = 321253732800; `level_dvd` has `hr : r ≤ 12`, conclusion `n ∣ 2^6*3^3*5^2*7*11*13*17*19*23` | agree | none |
| Description: "5376 divisors", "298-member budget set with maximum 18480" against 3.3.1 | divisors of C enumerated with the cost function of 3.3.1 | 5376 divisors; cost ≤ 1: 8 members, max 24; cost ≤ 2: 18, max 120; cost ≤ 12: 298, max 18480 | agree with the table rows r = 1, 2, 12 | none |
| Description: fibre bound `r^r C^(r−1)`, total `(H+1)^(r³) r^r C^(r−1)` against 3.3.3 | r = 1; r = 2 | r=1: 1 per key, H+1 in total; r=2: 4·C per key, (H+1)⁸·4·C in total; README lines 528–530 give the same expressions with C_ord | agree | none |
| Description: "Nine native proofs remain omitted"; names `level_dvd`, `finite_s_matrices_of_fusion_key`, `fusion_bound_of_prime_support`, `fusion_bound_of_finite_dimensions` | elaboration at this head | nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), nothing else; all four declared; `F.ncard ≤ r ^ r` in the third | agree | none |
| Description: "only the README changed (12 lines of sections 3.3.4–3.3.5)" | last commit against its parent | README only, 6 insertions and 6 deletions; hunks at lines 600 and 609 (3.3.4) and 645 (3.3.5) | agree | none |
| Description: the three suppliers and "all three … are on main" | Needs lines of 1.3, 2.1, 3.2, 3.3.5 against main | BraidedFusionAndModularData §§1.1, 2.2, 3.1, 3.2 headings present; PivotalSpherical "Layer 10: balanced, ribbon and the centre" present; SubspaceTheorem §8.2 and `finite_setOf_sum_unit_eq_one (S) (a : ι → K)` present | agree | none |
| Description: "equations 16, 17, 39 all have the conjugate fourth-root phase" against 2.1 | README lines 160–162 | README: (16), (17), (39) agree on ζ₄^(−α); (16), (17) carry the conjugate fourth-root phase | agree | none |
| Description: "ordinary Dirichlet or Selmer finiteness does not replace …" | search of both files | 0 occurrences of Dirichlet or Selmer in the folder | not in the head | C01 |

The rows for the untouched statements stand as in the previous review, of `d2107b7`.

- Source locators: the folder did not change, so none was added or altered; none reread this round.
- Library and roadmaps opened: SubspaceTheorem README §8.2 and `finite_setOf_sum_unit_eq_one` in its `Suggested.lean`; the headings of BraidedFusionAndModularData §§1.1, 2.2, 3.1, 3.2 and of PivotalSpherical Layer 10, all on main.
- Cross-roadmap citations resolved: 3 roadmaps, 6 sections, all found; no section changed, so no citation table is due.
- Elaboration: `Suggested.lean` elaborated at this head, nine `sorry` warnings and nothing else.
- Automatic checks: rerun, all passed at this head. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the folder.
- Pull request text: the title equals the README's title; the description says the pull request adds the roadmap with README, metadata and `Suggested.lean` (966 lines, 3 files: agrees); its prose was read sentence by sentence against the head, one remark (C01). The generated dependency block still lists BraidedFusionAndModularData as an open supplier, ticked, while the prose and main both have it on main; that block is tool-generated and outside this check.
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
