# Review of ModularDataClassificationCertificates (pull request #4815 at 2d54b6a)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs are mathematically correct. Section 3.3.5 now consumes SubspaceTheorem §8.2 for the unit equation, on the same carriers, and `Suggested.lean` states the S-matrix fibre count and the fixed-field fusion bound; both statements were recomputed and are true as written, and neither closes by one tactic. There is one small correction and one format note, neither blocking; the scope questions stay with the human reviewers.

## C01 — The summary and the frame of 3.3.3 still call the fusion bound "independently supplied", though 3.3.5 now derives it from a named supplier

The summary (lines 13–17) says "conditional total finiteness under an independently supplied fusion bound" and "the fixed-field proper S-unit reduction … with its independent arithmetic providers"; 3.3.3 opens with "Assume independently" and its Needs line ends "the independently supplied H". The body of 3.3.3 (lines 532–533) and 3.3.5 now say where H comes from: the adapters owned here and SubspaceTheorem §8.2, in affine form, with no proper projective equation. A reader of the summary alone still concludes that H has no provider. Say in the summary that the bound follows from the reduction of 3.3.5 with SubspaceTheorem §8.2, and in the Needs line of 3.3.3 "the bound H of §3.3.5" (3.3.3 may keep H as a hypothesis of its counting statement).

## N01 — Branch words in the README, and the letter C used twice in 3.3.5

"SubspaceTheorem is a roadmap owner on main" (3.3.5) and "on roadmap main" (Ownership) date the text; "SubspaceTheorem §8.2 states it" is enough. In 3.3.5, `K=ℚ(ζ_C)` uses C for the constant of 3.3.1 a few lines after `S²=δC` uses it for charge conjugation.

## Previous findings

- R01 — repaired: "For the native route consume SubspaceTheorem §8.2's `finite_setOf_sum_unit_eq_one` with `ι=Fin r`, coefficients all 1"; the Needs line and the ownership paragraph name the supplier.
- R02 — repaired: `finite_s_matrices_of_fusion_key` and `fusion_bound_of_prime_support` are in `Suggested.lean` under their README names and elaborate; the module docstring says what still needs the full predicate.
- C01 — repaired: "For FullAdmissible data with 1≤r≤12, take K=ℚ(ζ_C) … and P the finite set of its prime ideals lying above the rational primes 2,3,5,7,11,13,17,19,23"; 3.3.4 names the adapters left.
- C02 — repaired: the description says "SubspaceTheorem section8.2 on roadmap main owns unit-equation finiteness … This roadmap owns the fixed-field, literal norm-to-ideal-support and finite-normalization adapters."
- N01 — repaired: the key set is in a code span, the divisor set is `K_ord`, the prime set is P, and 3.3 points to "§§1.2, 2.1". One letter is still doubled (N01 above).
- N02 — repaired: no line of `Suggested.lean` exceeds 100 characters; "Section 3.3.5" has its space.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3.3 | SubspaceTheorem §8.2 | yes (main) | yes: finiteness of nondegenerate solutions of `∑ a i * x i = 1` in `S.unit K` | used through 3.3.5 |
| 3.3.4 | SubspaceTheorem §8.2 | yes (main) | yes | same statement |
| 3.3.5 | SubspaceTheorem §8.2, `finite_setOf_sum_unit_eq_one` | yes (main; README §8.2 and its `Suggested.lean`) | yes: `S : Finset (HeightOneSpectrum (𝓞 K))`, `a : ι → K`, `x : ι → Kˣ`, `x i ∈ (S : Set _).unit K`, `TauCeti.IsNondegenerateSolution a x` | the carriers of 3.3.5 are the same; `ι = Fin r`, `a = 1` |
| Ownership | SubspaceTheorem §8.2 | yes (main) | yes | |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `finite_s_matrices_of_fusion_key` | general r ≥ 1; r = 1; semion key r = 2 | `Σ_k n_ij^k S_mk = (S_mi/d_m)S_mj`; δ ≥ 1; rows independent so r distinct characters; S_mi = λ^(0)_m λ^(m)_i; count ≤ r! ≤ r^r. r=1: 1 ≤ 1. Semion: 2 matrices ≤ 4 | true under `SpectralConditions` alone | none |
| `fusion_bound_of_prime_support` | general; r = 1, K = ℚ, P = ∅, δ = 1 | conj S = SC; f_m = Σ_i χ_m(i)χ_m(i*) = δ/d_m² integral; δ ∉ v gives v(d_m²) = 0; x_m > 0, Σ x_m = 1; d_m² = x_m/x_0; n ≤ Σ 1/√x_l. r=1: n = 1, H = 1 | true; hypotheses satisfiable; H depends on K, φ, P, r only | none |
| 3.3.5 use of SubspaceTheorem §8.2 | `ι = Fin r`, `a = 1`, x_m = d_m²/δ | Σ 1·x_m = 1; each nonempty subsum > 0 under φ, so ≠ 0 in K; matches `IsNondegenerateSolution` (sum 1, no vanishing nonempty subsum) | hypotheses of the supplier met | none |
| 3.3.5 field and primes for FullAdmissible | 𝔭 a prime of ℚ(ζ_C) with δ ∈ 𝔭, 𝔭 ∩ ℤ = p | product of the distinct conjugates of δ lies in 𝔭 ∩ ℤ, so p ∣ norm(D²); its primes are those of N; N ∣ C = 2⁶·3³·5²·7·11·13·17·19·23 | p among the nine primes; one (K, P) covers ranks ≤ 12 | none |
| 3.3.3 total count | key set, S, twists | (H+1)^(r³) keys · r^r matrices · C^(r−1) twist tuples; dual fixed by S² = δC with δ > 0 | as stated | none |

The rows for the untouched statements stand as in the previous review, of `b6ffc0a`.

- Source locators: the change adds none; the seeded targets 3.3 and its neighbours gain no new locator, and Evertse Theorem 1 with c = 1, d = 0 stands as read in the previous review.
- Library and roadmaps opened at the pin and on main: `TauCeti.IsNondegenerateSolution` (`TauCeti/NumberTheory/UnitEquation/Nondegenerate.lean`), SubspaceTheorem §8.2 and `finite_setOf_sum_unit_eq_one` in its `Suggested.lean`; BraidedFusionAndModularData §§1.1, 2.2, 3.1, 3.2 are on main under those numbers.
- Cross-roadmap citations resolved: 4 (table above), all found and all stating what is used.
- Elaboration: `Suggested.lean` elaborates with nine `sorry` warnings and nothing else; the elaborated types of the two new theorems were compared with 3.3.3 and 3.3.5 (both carry `{r} [NeZero r]`, matching "rank r≥1"). One-tactic probes (`simp`, `infer_instance`, `exact ⟨0, by simp⟩`, `Set.toFinite`) close neither new theorem.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the folder.
- Pull request text: adds a new roadmap; the prose matches the head (nine omitted proofs, the two new declarations, `K_ord` and P, SubspaceTheorem §8.2 as supplier, ℚ(ζ_C)). Its generated dependency block still lists BraidedFusionAndModularData as open; that roadmap is on main.
- Overlap check: read BraidedFusionAndModularData, SubspaceTheorem, DiophantineApproximationAndTranscendence; the categorical S-matrix, Verlinde formula, Gauss sums and projective relations are owned by BraidedFusionAndModularData and cited; finiteness of the unit equation over a number field is owned by SubspaceTheorem §8.2 and now cited; numerical admissibility, the fibre count and the fixed-field reduction are this roadmap's.
- Source independence: changed passages only: 3 added passages (the closing paragraph of 3.3.3, the field-and-primes paragraph and the native-route paragraph of 3.3.5) compared with SubspaceTheorem §8.2 and with the notes on Evertse §1 of the previous review, none shared beyond declaration names; largest share Ng–Rowell–Wen, about 90 of 130 locators; no layer added, removed or reordered, so the arrangement was not compared again.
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
