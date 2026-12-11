# Review of ModularDataClassificationCertificates (pull request #4815 at d2107b7)

**Verdict:** accepted

**Summary.** Accepted: the one format note of the previous review is repaired, and the 12 changed lines (three passages of 3.3.4 and 3.3.5 in the README) are rewordings that change no statement and agree with 3.3.1 and 3.3.3. There are no findings, no small corrections and no format notes. The scope questions stay with the human reviewers.

## Previous findings

- N01 — repaired: 3.3.5 has "use C_ord, the order constant of §3.3.1, as in §3.3.3"; 3.3.4 has "the total count of §3.3.3 under its hypothesis H, plus the §3.3.5 bound → unconditional total finiteness".

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3.4 | SubspaceTheorem §8.2 (through 3.3.5, for the unconditional corollary) | yes (main: "8.2 The unit equation in `n` variables") | yes: finiteness of nondegenerate solutions of the affine unit equation in `S.unit K` | the changed Needs line itself cites only §§1.1–1.2, 3.3.1, 3.3.2, 3.3.3, 3.3.5 of this roadmap |
| 3.3.5 | SubspaceTheorem §8.2, `finite_setOf_sum_unit_eq_one` | yes (main, README and `Suggested.lean`) | yes: `S : Finset (HeightOneSpectrum (𝓞 K))`, `a : ι → K`, `x : ι → Kˣ`, `IsNondegenerateSolution a x`; stated there with `sorry` | the changed sentence of 3.3.5 does not touch this citation |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.3.5 fixed field `K=ℚ(ζ_C_ord)` with `C_ord` "of §3.3.1, as in §3.3.3" | constant recomputed; N = 1; N a proper divisor | 2⁶·3³·5²·7·11·13·17·19·23 = 321253732800 = C of 3.3.1; 3.3.3 writes C_ord for it; N=1: ℚ ⊆ K; N \| C_ord: ℚ(ζ_N) ⊆ ℚ(ζ_C_ord) | one constant, one name; cross-reference resolves | none |
| 3.3.4 dependency sentence: total count of 3.3.3 under H, plus 3.3.5 → unconditional total | r = 1; r = 2; H absent | r=1: (H+1)·1·C_ord⁰ = H+1; r=2: ≤ (H+1)⁸·4·C_ord; without H only the per-key bound r^r C_ord^(r−1) | agrees with 3.3.3 ("H is a hypothesis of the total-count statement") | none |
| 3.3.4 Needs line | inputs listed against 3.3.3 and 3.3.5 | 3.3.3 total count uses H; 3.3.5 Needs uses only the contraction of 3.3.3, not its total count; order 3.3.3 per-key → 3.3.5 → total → 3.3.4 | acyclic, as before | none |

The rows for the untouched statements stand as in the previous review, of `33c506a`.

- Source locators: the change adds none and alters none; the seeded targets gain no locator in the changed passages.
- Library and roadmaps opened: SubspaceTheorem README §8.2 and `finite_setOf_sum_unit_eq_one` in its `Suggested.lean`, on main.
- Cross-roadmap citations resolved: 2 (table above), both found and stating what is used.
- Elaboration: `Suggested.lean` is unchanged since `33c506a`; elaborated again at this head, nine `sorry` warnings and nothing else.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the folder.
- Pull request text: adds a new roadmap; the prose matches the head (3.3.5 refers to the `C_ord` convention of 3.3.3, 3.3.4 spells out the total count under H, README alone changed).
- Overlap check: read BraidedFusionAndModularData, SubspaceTheorem, DiophantineApproximationAndTranscendence; the categorical S-matrix, Verlinde formula, Gauss sums and projective relations are owned by BraidedFusionAndModularData and cited; finiteness of the unit equation over a number field is owned by SubspaceTheorem §8.2 and cited; numerical admissibility, the fibre count and the fixed-field reduction are this roadmap's.
- Source independence: changed passages only: 3 changed passages (the dependency sentence and Needs line of 3.3.4, the `C_ord` sentence of 3.3.5) compared with SubspaceTheorem §8.2, none shared; they cite no other source; largest share Ng–Rowell–Wen, about 90 of 130 locators; no layer added, removed or reordered, so the arrangement was not compared again.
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
