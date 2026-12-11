# Review of ModularDataClassificationCertificates (pull request #4815 at d2107b7)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review of this head, which had no findings, and the description as it now stands agrees with the head on every claim that was checked against it; the one small correction of the previous review (the sentence on Dirichlet and Selmer finiteness) is repaired. There are no findings, no small corrections and no format notes. The scope questions stay with the human reviewers.

## Previous findings

- none: the previous report (of this same head) had no findings. Its one small correction, about the description, is repaired:
- C01 (previous) — repaired: the Dirichlet/Selmer clause is gone; the description now reads "The native affine route consumes SubspaceTheorem section8.2 finite_setOf_sum_unit_eq_one with coefficients one and positive nondegenerate tuples", which is what 3.3.5 says.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "uniform necessary bound C=321253732800" against 3.3.1 and `level_dvd` | product recomputed; Lean conclusion read | 2⁶·3³·5²·7·11·13·17·19·23 = 321253732800; `level_dvd` has `hr : r ≤ 12` and that product as divisor | agree | none |
| Description: "5376 divisors" against 3.3.1 | divisor count from the exponents | (6+1)(3+1)(2+1)·2⁶ = 5376; README table row r = 12 reads 298, 18480 | agree | none |
| Description: fibre bound `r^r C^(r−1)`, total `(H+1)^(r³) r^r C^(r−1)` against 3.3.3 | r = 1, r = 2 | r=1: 1 per key, H+1 in total; r=2: 4·C = 1285014931200 per key; README gives the same expressions with C_ord | agree | none |
| `finite_s_matrices_of_fusion_key` (cited by the description: "its r^r cardinal bound") | r = 1, 2 (r = 0 excluded by `[NeZero r]`) | r=1: S=(1) forced by d_0=1, bound 1; r=2: bound 4; conclusion `F.Finite ∧ F.ncard ≤ r ^ r` | agrees with 3.3.3 | none |
| Description: "Nine native proofs remain omitted"; `level_dvd`, `fusion_bound_of_prime_support`, `fusion_bound_of_finite_dimensions` named | elaboration at this head | nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), nothing else; all named declarations present | agree | none |
| Description: "only the README changed (12 lines of sections 3.3.4–3.3.5)" | last commit against its parent | README only, 6 insertions and 6 deletions | agree | none |
| Description: N01 addressed, "section 3.3.5 refers to the C_ord convention already introduced in section 3.3.3" | 3.3.3 and 3.3.5 read | 3.3.3: "Write C_ord for §3.3.1's uniform order constant"; 3.3.5: "use C_ord, the order constant of §3.3.1, as in §3.3.3"; 3.3.4 cites "the total count of §3.3.3 under its hypothesis H" | agree | none |
| Description: the 3.3.5 route (affine sum-one equation, no added coordinate, Evertse Theorem 1 primary, Q(ζ_C_ord) and primes above its rational prime divisors) | 3.3.5 read sentence by sentence | README: `x_m=d_m²/δ`, Σ x_m = 1, positive subsums; "needs no added coordinate −1 or projective scaling"; K=ℚ(ζ_C_ord), primes above 2,…,23 | agree | none |
| Description: the three suppliers and "all three … are on main" | Needs lines against main | BraidedFusionAndModularData §§1.1, 2.2, 3.1, 3.2 present; PivotalSpherical "Layer 10: balanced, ribbon and the centre" present; SubspaceTheorem §8.2 and `finite_setOf_sum_unit_eq_one (S) (a : ι → K)` present | agree | none |
| Description: "equations 16, 17, 39 all have the conjugate fourth-root phase" against 2.1 | README 2.1 | README: (16), (17), (39) agree on ζ₄^(−α) | agree | none |

The rows for the untouched statements stand as in the previous review, of `d2107b7`.

- Source locators: the folder did not change, so none was added or altered; none reread this round.
- Library and roadmaps opened: SubspaceTheorem README §8.2 and `finite_setOf_sum_unit_eq_one` in its `Suggested.lean`; the headings of BraidedFusionAndModularData §§1.1, 2.2, 3.1, 3.2 and of PivotalSpherical Layer 10, all on main.
- Cross-roadmap citations resolved: 3 roadmaps, 6 sections, all found; no section changed, so no citation table is due.
- Elaboration: `Suggested.lean` elaborated at this head, nine `sorry` warnings and nothing else.
- Automatic checks: rerun, all passed at this head. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the folder.
- Pull request text: the title equals the README's title; the description says the pull request adds the roadmap with README, metadata and `Suggested.lean` (966 lines, 3 files: agrees); its prose was read sentence by sentence against the head, no remark. The generated dependency block still lists BraidedFusionAndModularData as an open supplier while the prose and main both have it on main; that block is tool-generated and outside this check.
- Overlap check: read BraidedFusionAndModularData, QuantumGroupModularData, SubspaceTheorem; the categorical S-matrix, Verlinde formula, Gauss sums and projective relation are owned by BraidedFusionAndModularData and cited; unit-equation finiteness by SubspaceTheorem §8.2 and cited; numerical admissibility, the fibre count and the fixed-field reduction are this roadmap's; nothing shared with QuantumGroupModularData, which at its open head owns the quantum-group specialisation of those identities (Weyl-sum S-matrix, root-lattice modularity) and no numerical classification.
- Source independence: changed passages only: 0 changed passages, so none compared; largest share Ng–Rowell–Wen, about 90 of 130 locators; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023); 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 3.3.5 transfers the S-unit argument of Bruillard–Ng–Rowell–Wang (2016, rank-finiteness) with Evertse (1984) to numerical data; rests on the README and the four texts read.

## Not verifiable

- Ng–Rowell–Wen, arXiv:2308.09670v2: not reread this round; the folder is unchanged.
- EGNO Proposition 8.13.8 and Nobs–Wolfart: not read, as before.
- The description's glosses of Bruillard–Ng–Rowell–Wang Proposition 4.3 (a count of solutions) and Question 4.6 (an explicit dimension bound): that text was not opened this round; the README cites both locators without the glosses.
- That hosted CI passed at this head, and that the last repair used no `native_decide`, as the description says: not checked; the file was elaborated locally instead and contains no `native_decide`.

## Source issues

- none

## For the human reviewers

- Scope: the lists of Layer 3 come from a computer search; Ng–Rowell–Wen v2 is an arXiv preprint of several hundred pages, mostly tables, and was not reread.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe its tables. The preprint's licence was not examined.
- Scope: 3.3.1 (level bound, budget table), 3.3.3 (fibre count) and 3.3.5 (numerical S-unit reduction) are the roadmap's own derivations; no cited source states them for numerical data. They were recomputed.
- Scope: 2.1 owns irreducibility and invariance of the selected Weil models, which its source takes from Nobs–Wolfart; that text was not read.
- Scope: the authorship line at the end of the README and the description name machine assistance in drafting and source review.
- Not tested: the wording and the arrangement of the README were not compared with Ng–Rowell–Wen, the source with the largest share of the locators.
