# Review of ModularDataClassificationCertificates (pull request #4815 at 4520eba)

**Verdict:** accepted

**Summary.** Accepted: the small correction and the format note of the previous review are repaired, and the changed sentences are true against SubspaceTheorem §8.2 as it stands on main. The repair leaves one small correction (the Needs lines of 3.3.3 and 3.3.5 now cite each other) and one format note, neither blocking. The scope questions stay with the human reviewers.

## C01 — The Needs lines of 3.3.3 and 3.3.5 now cite each other, although neither statement needs the other's conclusion

The Needs line of 3.3.3 (line 544) ends "and the bound H of §3.3.5", and the Needs line of 3.3.5 (line 695) lists §3.3.3. An implementer reading the two lines finds a loop and cannot tell which to prove first. There is none in the mathematics: the per-key fibre count of 3.3.3 uses no H, its total count takes H as a hypothesis ("For this counting statement assume …", line 507), and 3.3.5 uses from 3.3.3 only the Verlinde contraction `Σ_k N_ij^k S_mk = (S_mi/d_m) S_mj`. Only the unconditional total, the count of 3.3.3 with the H of 3.3.5 put in, needs both. In the Needs line of 3.3.3 say that H is a hypothesis of the counting statement and that §3.3.5 is needed only for the unconditional corollary; in that of 3.3.5, cite "the Verlinde contraction of §3.3.3". (The wording "the bound H of §3.3.5" was the previous review's own suggestion; it should have said this.)

## N01 — Two leftovers of the wording that was repaired elsewhere

The dependency paragraph of 3.3.4 still has "an independent fusion bound H → total finiteness" (line 599) and its Needs line "§3.3.3's independently bounded keys" (line 607), beside the repaired summary and 3.3.3. In 3.3.3, `S²=D²C` and "the exact raw twist order divides C" (lines 525–527) use C for charge conjugation and for the order constant two lines apart; `C_ord`, introduced in 3.3.5, would serve there as well.

## Previous findings

- C01 — repaired: "total finiteness conditional on the fusion bound derived by §3.3.5 from SubspaceTheorem §8.2 and the owned arithmetic adapters"; 3.3.3 opens "For this counting statement assume …"; its Needs line is C01 above.
- N01 — repaired: "SubspaceTheorem §8.2 states the affine unit-equation theorem; its proof remains an obligation of that supplier"; "write C_ord for §3.3.1's uniform order constant C, distinct from charge conjugation C above".

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary | SubspaceTheorem §8.2 | yes (main) | yes: finiteness of nondegenerate solutions of `∑ a i * x i = 1` in `S.unit K` | used through 3.3.5 |
| 3.3.3 | SubspaceTheorem §8.2 | yes (main) | yes | same statement, through 3.3.5 |
| 3.3.5 | SubspaceTheorem §8.2, `finite_setOf_sum_unit_eq_one` | yes (main: README "8.2 The unit equation in `n` variables" and its `Suggested.lean`) | yes: `S : Finset (HeightOneSpectrum (𝓞 K))`, `a : ι → K`, `x : ι → Kˣ`, `IsNondegenerateSolution a x`; stated there with `sorry` | "its proof remains an obligation of that supplier" is accurate |
| Ownership | SubspaceTheorem §8.2 | yes (main) | yes | |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary: total finiteness conditional on the bound of 3.3.5 | r = 1; general r ≤ 12 | r=1: H = 1, count (1+1)^1·1^1·C^0 = 2 ≥ 1 actual input. General: (H+1)^(r³)·r^r·C^(r−1), H from `fusion_bound_of_prime_support` | agrees with 3.3.3 and 3.3.5 | none |
| 3.3.3 frame: H a hypothesis, derived in 3.3.5 | fibre count without H; total with H | per key ≤ r^r·C^(r−1) uses no H; key set `{0,…,H}^{(Fin r)^3}` has (H+1)^(r³) elements; 3.3.5 uses only the contraction of 3.3.3 | true; Needs lines loop in wording only | C01 |
| 3.3.5: K = ℚ(ζ_C_ord), P above 2,…,23 | C_ord recomputed; N ∣ C_ord | 2⁶·3³·5²·7·11·13·17·19·23 = 321253732800, equal to the constant of 3.3.1; its prime divisors are exactly the nine listed; ℚ(ζ_N) ⊆ ℚ(ζ_C_ord) | renaming changes no statement | none |
| 3.3.5 and Ownership: what SubspaceTheorem §8.2 states | `ι = Fin r`, `a = 1`, x_m = d_m²/δ | supplier theorem is affine (`sum = 1`, no vanishing nonempty subsum), on `Finset (HeightOneSpectrum (𝓞 K))`; Σ x_m = 1, subsums > 0 under φ | sentence true; supplier proof omitted there, as said | none |

The rows for the untouched statements stand as in the previous review, of `2d54b6a`.

- Source locators: the change adds none and alters none; the seeded targets gain no new locator in the changed passages.
- Library and roadmaps opened: SubspaceTheorem README §8.2 and `finite_setOf_sum_unit_eq_one` with its homogeneous corollary in its `Suggested.lean`, on main.
- Cross-roadmap citations resolved: 4 (table above), all found and all stating what is used.
- Elaboration: `Suggested.lean` is unchanged since `2d54b6a` and elaborates with nine `sorry` warnings and nothing else.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the folder.
- Pull request text: adds a new roadmap; the prose matches the head (the summary and 3.3.3 name the route through 3.3.5, `C_ord`, nine omitted proofs, README alone changed since the last head). Its generated dependency block still lists BraidedFusionAndModularData as open; that roadmap is on main.
- Overlap check: read BraidedFusionAndModularData, SubspaceTheorem, DiophantineApproximationAndTranscendence; the categorical S-matrix, Verlinde formula, Gauss sums and projective relations are owned by BraidedFusionAndModularData and cited; finiteness of the unit equation over a number field is owned by SubspaceTheorem §8.2 and cited; numerical admissibility, the fibre count and the fixed-field reduction are this roadmap's.
- Source independence: changed passages only: 5 changed passages (the summary, the frame and Needs line of 3.3.3, the two sentences of 3.3.5, the ownership sentence) compared with SubspaceTheorem §8.2, none shared beyond the declaration name; largest share Ng–Rowell–Wen, about 90 of 130 locators; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023); 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 3.3.5 transfers the S-unit argument of Bruillard–Ng–Rowell–Wang (2016, rank-finiteness) with Evertse (1984) to numerical data; rests on the README and the four texts read.

## Not verifiable

- Ng–Rowell–Wen, arXiv:2308.09670v2: not reread this round; the change touches none of its locators.
- EGNO Proposition 8.13.8 and Nobs–Wolfart: not read, as before; untouched by the change.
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
