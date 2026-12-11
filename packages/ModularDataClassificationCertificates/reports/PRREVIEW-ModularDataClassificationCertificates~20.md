# Review of ModularDataClassificationCertificates (pull request #4815 at 33c506a)

**Verdict:** accepted

**Summary.** Accepted: the small correction and the format note of the previous review are repaired, and the 24 changed lines are true: the Needs lines of 3.3.3, 3.3.4 and 3.3.5 now describe an acyclic order (per-key fibre count, then the fusion bound of 3.3.5 from the Verlinde contraction alone, then the unconditional total). One format note remains, not blocking. The scope questions stay with the human reviewers.

## N01 — C_ord is introduced twice, the second time with "above" pointing at the wrong place

3.3.3 (line 526) now introduces `C_ord`, and 3.3.5 (lines 648–649) introduces it again as "§3.3.1's uniform order constant C, distinct from charge conjugation C above". The second introduction would read better as "C_ord, the order constant of §3.3.1, as in §3.3.3". "H-hypothesis key count" (3.3.4, lines 603 and 612) is shorthand that "the total count of §3.3.3 under its hypothesis H" would say plainly.

## Previous findings

- C01 — repaired: "H is a hypothesis of the total-count statement; the per-key fibre argument needs no H"; 3.3.5 needs "the Verlinde contraction of §3.3.3, not its H-hypothesis total-count conclusion".
- N01 — repaired: 3.3.4 has "the H-hypothesis count of §3.3.3 plus the §3.3.5 bound → unconditional total finiteness"; 3.3.3 has "Write C_ord for §3.3.1's uniform order constant, distinct from charge conjugation C".

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3.3 | SubspaceTheorem §8.2 | yes (main) | yes: finiteness of nondegenerate solutions of `∑ a i * x i = 1` in `S.unit K` | used through 3.3.5 only, for the unconditional corollary |
| 3.3.4 | SubspaceTheorem §8.2 | yes (main) | yes | same statement, through 3.3.5 |
| 3.3.5 | SubspaceTheorem §8.2, `finite_setOf_sum_unit_eq_one` | yes (main: README "8.2 The unit equation in `n` variables" and its `Suggested.lean`) | yes: `S : Finset (HeightOneSpectrum (𝓞 K))`, `a : ι → K`, `x : ι → Kˣ`, `IsNondegenerateSolution a x`; stated there with `sorry` | unchanged since the previous review |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.3.3 fibre and total counts in `C_ord` | r = 1; r = 2; general r ≤ 12 | r=1: per key 1^1·C_ord^0 = 1, total (H+1)·1. r=2: per key ≤ 4·C_ord, total ≤ (H+1)^8·4·C_ord. Same values as with the former letter C | renaming changes no statement | none |
| 3.3.3 Needs: per-key argument uses no H | contraction recomputed | Σ_k N_ij^k S_mk = Σ_l (S_li S_lj/d_l)·(SS†)_ml/D² = S_mi S_mj/d_m; ≤ r tuples, r^r matrices, C_ord^(r−1) twists: no H enters | true | none |
| 3.3.5 Needs: only the contraction of 3.3.3 | inputs of 3.3.5 listed | χ_m(i)=S_mi/d_m eigenvalue of N_i (contraction); δ = d_m² f_m; x_m = d_m²/δ; H = ⌈max Σ_l 1/√x_l⌉: the count of 3.3.3 is not used | true; order 3.3.3 per-key → 3.3.5 → unconditional total → 3.3.4 is acyclic | none |
| 3.3.4 dependency sentence and Needs | H given; H from 3.3.5 | with H: X = all FullAdmissible inputs, finite of size ≤ (H+1)^(r³) r^r C_ord^(r−1), Z = X; without H: only per-key bound | agrees with 3.3.3 and 3.3.5 | none |
| `C_ord` against 3.3.1 | constant recomputed | 2⁶·3³·5²·7·11·13·17·19·23 = 321253732800, the constant of 3.3.1 (line 386) | one constant, one name in 3.3.3 and 3.3.5 | N01 |

The rows for the untouched statements stand as in the previous review, of `4520eba`.

- Source locators: the change adds none and alters none; the seeded targets gain no locator in the changed passages.
- Library and roadmaps opened: SubspaceTheorem README §8.2 and `finite_setOf_sum_unit_eq_one` in its `Suggested.lean`, on main.
- Cross-roadmap citations resolved: 3 (table above), all found and all stating what is used.
- Elaboration: `Suggested.lean` is unchanged since `4520eba`; elaborated again at this head, nine `sorry` warnings and nothing else.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the folder.
- Pull request text: adds a new roadmap; the prose matches the head (per-key proof without H, H a hypothesis of the total count, 3.3.5 consuming only the contraction, `C_ord` in the fibre count, README alone changed). Its generated dependency block still lists BraidedFusionAndModularData as open; that roadmap is on main.
- Overlap check: read BraidedFusionAndModularData, SubspaceTheorem, DiophantineApproximationAndTranscendence; the categorical S-matrix, Verlinde formula, Gauss sums and projective relations are owned by BraidedFusionAndModularData and cited; finiteness of the unit equation over a number field is owned by SubspaceTheorem §8.2 and cited; numerical admissibility, the fibre count and the fixed-field reduction are this roadmap's.
- Source independence: changed passages only: 5 changed passages (the twist-count paragraph and Needs line of 3.3.3, the dependency sentence and Needs line of 3.3.4, the Needs line of 3.3.5) compared with SubspaceTheorem §8.2, none shared; they cite no other source; largest share Ng–Rowell–Wen, about 90 of 130 locators; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023); 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 3.3.5 transfers the S-unit argument of Bruillard–Ng–Rowell–Wang (2016, rank-finiteness) with Evertse (1984) to numerical data; rests on the README and the four texts read.

## Not verifiable

- Ng–Rowell–Wen, arXiv:2308.09670v2: not reread this round; the change touches none of its locators.
- EGNO Proposition 8.13.8 and Nobs–Wolfart: not read, as before; untouched by the change.
- That hosted CI passes at this head (the description says it is pending): not checked; the file was elaborated locally instead.

## Source issues

- none

## For the human reviewers

- Scope: the lists of Layer 3 come from a computer search; Ng–Rowell–Wen v2 is an arXiv preprint of several hundred pages, mostly tables, and was not reread.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe its tables. The preprint's licence was not examined.
- Scope: 3.3.1 (level bound, budget table), 3.3.3 (fibre count) and 3.3.5 (numerical S-unit reduction) are the roadmap's own derivations; no cited source states them for numerical data. They were recomputed.
- Scope: 2.1 owns irreducibility and invariance of the selected Weil models, which its source takes from Nobs–Wolfart; that text was not read.
- Scope: the authorship line at the end of the README and the description name machine assistance in drafting and source review.
- Not tested: the wording and the arrangement of the README were not compared with Ng–Rowell–Wen, the source with the largest share of the locators.
