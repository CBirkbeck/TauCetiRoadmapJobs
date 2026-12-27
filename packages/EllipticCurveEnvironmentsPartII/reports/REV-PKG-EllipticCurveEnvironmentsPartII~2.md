<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47649#issuecomment-8117273417 -->
Review (claude) of 6c3ec3e

Verdict: accepted

**Source independence:** 24 passages compared with 4 sources (15 sampled statements, 4 manuscript passages, 5 further routes and docstrings), none shared; largest share OAI26lib, 17 of 26 locator groups; contents compared with OAI26lib (its files, which have no order): independent.

**Research link:** The addition law, theta-section calculus and metrics at all places are prerequisites of the elliptic transfer of OpenAI (2026), OAI26BSD §3.2 and Theorem 3.7, and are compared with the canonical metric of OpenAI (2026), OAI26TSF Definition 2.9; classical inputs are Weierstrass's σ and Tate's limit. Rests on the README and on those two passages as read.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematical collection's unrefereed formal statements and their research use. The targets concern complex analysis, algebraic curves and arithmetic heights. Their carriers and principal results occur in OAI26lib; the native generalizations use pinned curve and function-field mathematics. DLMF23 (23.6.9) supplies the additional classical sigma comparison.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. The one finding of the first review (the description of a disc ball at radius `|π|^k` with no bound on `k`) is repaired, the pattern occurs nowhere else, and a full second pass over the sampled targets, the headline theorems, the two supplier additions and the Lean file found no finding. There are no small corrections and one format note, which does not block.

## Earlier finding, checked first

**F01 of the first review (P2): repaired.** The docstring of `exists_addSubgroup_carrier_discFunction_le` in `packages/EllipticCurveEnvironmentsPartII/Suggested.lean` now reads: "for complete discretely valued `K` with uniformiser `π`, `k ≥ 1` and `r = |π|^k` it is the set of points that are `0` or have `|x(P)| ≥ |π|^(−2k)`". With `k ≥ 1` the radius is below 1, so `ρ(P) ≤ r` forces `max(1, |x(P)|) ≥ r⁻² > 1`, that is `|x(P)| ≥ |π|^(−2k)`, and conversely. The counterexample of the first review (`k = 0`, the point `(0, 0)` of `y² = x³ − x` over ℚ₅) is now outside the sentence. The formal statement is unchanged, and only that docstring differs between the two heads.

The same pattern elsewhere: the three other places that describe a ball at a discrete radius are the Compare paragraph of 2.7a (it has `k ≥ 1`), the third Check of 2.7a (it takes `k = 1`) and the sentence "For `r ≥ 1` it is the whole group" of the same docstring (true, since `ρ ≤ 1`). None needs a change.

## N01 — The second Check of 1.4 says that (c) "is stated for d ≥ 0 only", while (c) is stated for d ≥ 1 and, at d = 0, only for [z] ≠ 0

A reader of the Check alone would take `dim S(0, z) = 0` to be asserted for every `z`; the first Check of the same list gives the exception. Wording only: "for d ≥ 1, and for d = 0 when [z] ≠ 0" would say it.

## Verified sound

This is a full second review, not only a check of the repair. I read the README (17 numbered sections), `Suggested.lean`, the manifest, the metadata, `additions.json`, both supplier units with the Lean of the first, and the filed text of board issue 42588 in full.

**Elaboration.** `lake env lean` on `packages/EllipticCurveEnvironmentsPartII/Suggested.lean`, from the content checkout at ade3dc5, exits 0 with two `sorry` warnings (lines 63 and 74) and nothing else. No `set_option`, no sorried data, three Mathlib imports and no import of a roadmap or another package. `#check @name` on the three declarations, in one separate file: `discFunction` keeps `[Field K]`; both theorems keep `[Field K]`, `[DecidableEq K]`, `IsNonarchimedean ⇑v`, `[W.IsShortNF]`, `v W.a₄ ≤ 1`, `v W.a₆ ≤ 1`, and the ball theorem `0 ≤ r`. These are the hypotheses of README 2.7a; nothing was lost.

**One-tactic probe, on every sorried theorem.** On copies of the file, `simp [discFunction]`, `rfl`, `infer_instance` and `exact?` each fail on both theorems of the file (unsolved goals; `rfl` failed; type class instance expected; `exact?` could not close the goal). On `additions/cmg-base-point-free-pencil-trick.lean` appended to `TauCetiRoadmap/CanonicalModelsAndGonality/Suggested.lean`, `simp` and `exact?` fail on both theorems. No padding. The subgroup theorem is a corollary of the disc law with `ρ(−P) = ρ(P)` and `ρ(0) = 0`, but it is the form in which the Summary states the headline and no single tactic or library lemma gives it.

**Headline theorems and the Lean file.**

| Headline of the Summary | README | In `Suggested.lean` |
| --- | --- | --- |
| Every theta model underlies a metrized theta model; δ_w and N_w are unique | 3.13, 3.9(e), 4.14(g) | Named in the module docstring as not statable: theta models, places of ℂ and metrized theta models are carriers of Part I's own target file, not of the pinned libraries. Checked: a search of the pinned Mathlib and Tau Ceti for theta models, metrized theta models and places of ℂ of this kind finds no declaration. |
| The addition law, X ∈ S(2, 0), Y ∈ S(3, 0), Y² = X³ + AXσ⁴ + Bσ⁶ | 1.1 | Named as not statable (σ of theta data, S(d, z)). The lattice laws that are statable are already in Tau Ceti and are cited, not restated. |
| dim S(d, z) = d, the Weierstrass basis, the pencil trick | 1.4(c), 1.6(b), 1.5 | Named as not statable (S(d, z)). The function-field form of the pencil trick is stated in the supplier addition. |
| The disc law over a nonarchimedean field and its balls | 2.7a | `discFunction_add_le_max`, `exists_addSubgroup_carrier_discFunction_le`, with the one definition `discFunction`, which has a real body. |

The three backticked names the README gives as its own are the three declarations of the file. Every other backticked name was resolved at the pins (table below).

**Adversarial pass.** Values are mine, computed in exact rational arithmetic where the row says so; the numerical witnesses at τ = 0.3 + 1.1i are those of the first review's table, which carries its values, and I rederived the identities behind them algebraically (rows 1.1).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Repaired docstring: `{ρ ≤ \|π\|^k}` = `{0}` ∪ `{\|x\| ≥ \|π\|^(−2k)}` for k ≥ 1 | ℚ₅, y² = x³ − 2, P = (3, 5), 2P = (129/100, −383/1000); k = 1, 2 | ρ(P) = 1, ρ(2P) = 25^(−1/2) = 1/5. k = 1: 2P in the ball (1/5 ≤ 1/5) and \|x\| = 25 ≥ 25; P not in the ball (1 > 1/5) and \|x\| = 1 < 25. k = 2: 2P not in the ball (1/5 > 1/25) and 25 < 625 | Both sides agree in all four cases | none |
| Same, the excluded case | k = 0, y² = x³ − x, (0, 0) | ρ = 1 ≤ 1 = r, \|x\| = 0 < 1: the two sets differ | k ≥ 1 is needed and is now stated | none |
| 0.17(a)–(d) | n = 12 over 2, 3, 5 and at an archimedean place; n = 8 over 2; 1 + 1 | 1/4, 1/3, 1, 12, all in [1/12, 12]; \|8\|₂ = 1/8 = 1/\|8\|; \|1 + 1\| = 2 = loss(2)·1 archimedean, 1/2 ≤ 1 over 2; empty sum 0 ≤ loss(0)·r = 0 | bounds sharp; loss correct at both kinds of place | none |
| 1.1(a) from the lattice law | σ = s·σ_Λ(c)·E, x = ℘(c)/s² | left side s²·(℘(c v) − ℘(c u))·σ_Λ²σ_Λ²·E(u)²E(v)²; right side s⁴σ_Λ²σ_Λ²E²E²·(℘(c v) − ℘(c u))/s²: equal | sign x([v]) − x([u]) is the one of Tau Ceti's law | none |
| 1.1(c) at the lattice | [v] = 0; [u] = 0 | [v] = 0: left μ(v, u)μ(−v, u)σ(u)² = σ(u)², right σ(u)²·1 − X(u)·0. [u] = 0: left −σ(v)², right 0 − 1·σ(v)² | the extension X = 1 over ℤ² is the right one | none |
| 1.1(e) | σ(2u) with E(2u) = E(u)⁴ | left s·(−℘′σ_Λ⁴)E⁴; right −2·(℘′/(2s³))·s⁴σ_Λ⁴E⁴ = −s℘′σ_Λ⁴E⁴ | equal | none |
| 1.1(g) | period 1 and period τ; w = 1/2 | α·1 = −η(1) from L(w + 1) = L(w); α·τ = −2πi − η(τ), which with α = −η(1) is η(1)τ − η(τ) = 2πi (Legendre for the positive basis 1, τ); L(1/2) = 0 and ζ_Λ(1/2) = η(1)/2 give α = −2ζ_Λ(1/2) | the two values of α agree | none |
| 1.2 Check on the tail | tail(it) against i·tail(t) | 2πi·Re(t/s)/(s·Im τ) against −2π·Im(t/s)/(s·Im τ): equal only when Re(t/s) = Im(t/s) = 0 | not complex-linear, as the Check says | none |
| 1.4(b) induction step | label z + a, section H = σⁿψ_z | ψ_z(a) ≠ 0 gives [z + a] ≠ 0 (needed at n = 0); ψ_(−a)(a) = σ(0)·φ = 0; label −a + (z + a) = z | the step closes at n = 0 as well | none |
| 1.4(c) | d = 0 with [z] = 0; d = −1; d = 1 | dimensions 1, 0 and 1; d = 0, [z] = 0 is excluded by the hypothesis, d < 0 is not claimed | (c) is correct as stated; the Check's wording is N01 | none to the statement |
| 1.5 | d = e = 2, h₁ = σ², h₂ = X, w = 0 and [w] ≠ 0; e = 3 | w = 0: kernel {(Xc, −σ²c)} of dimension 1, image 4 − 1 = 3 < 4. [w] ≠ 0: kernel 0, image 4 = 4. e = 3: 6 − 1 = 5 = d + e | the condition at e = d cannot be dropped | none |
| 1.6 | i = 0, …, 7; d = 0, 2, 3 | (a(i), b(i)) = (0,0), (0,1), (1,0), (0,1), (2,0), (1,1), (3,0), (2,1); 2a + 3b = 0, 3, 2, 3, 4, 5, 6, 7, so only i = 1 fails; weights of 0, 2, 3 number 1, 2, 3; m_(3,3)(0) = Y(0) = −1 | count d for d ≥ 1 and 1 for d = 0 | none |
| 2.7(b), 2.7a(i) ultrametric law | 13, 13 and 41 points on y² = x³ − 2, y² = x³ − x + 1, y² = x³ − 7x + 10 (multiples of (3,5); of (1,1); ±nP, ±nQ, iP + jQ for P = (1,2), Q = (2,2)), places over 2, 3, 5, 7, 11, 13, 383 | (13² + 13² + 41²)·7 = 14133 ordered pairs; violations of ρ(P + Q) ≤ max(ρ(P), ρ(Q)): 0 | the counts of the README's Check are reproduced | none |
| 2.7(b) proof of the law | the three chord relations from (X − x₁)(X − x₂)(X − x₃) = X³ + aX + b − (mX + t)² | coefficients: x₁ + x₂ + x₃ = m²; e₂ = a − 2mt; x₁x₂x₃ = t² − b. Under \|x₁\| ≥ \|x₂\| > max(1, \|x₃\|): \|x₁x₂\|² ≤ \|x₁\|·max(\|x₁x₂x₃\|, 1), giving \|x₂\| ≤ \|x₃\| or \|x₁\|\|x₂\|² ≤ 1 | both contradict; no use of the characteristic or of Δ | none |
| 2.7(c), discriminant identity | 200 random rational (x, a, b), y² = x³ + ax + b | d²·16(9x² − 4d) + 4y²·4(−108x³ − 27y² + 54xd) − (−16(4a³ + 27b²)) = 0 in all 200 | identity holds | none |
| 2.7a, integrality | ℚ₅, y² = x³ + 5⁻⁶, P = (2/25, 3/125) | slope 2/5, 2P = (0, 1/125); ρ(P) = 1/5, ρ(2P) = 1 > 1/5 | the law fails without \|b\| ≤ 1 | none |
| 2.7a, cusp | y² = x³, t = x/y | x = t⁻², ρ = max(1, \|t\|⁻²)^(−1/2) = min(1, \|t\|) | (i) is the ultrametric inequality of K: no condition on Δ | none |
| 2.7a(i), balls | r < 0, r = 0, r ≥ 1; strict ball at r = 0 | ∅ (not a subgroup, excluded by r ≥ 0); {0}; the whole group; ∅ (excluded by r > 0) | ranges of r are exact | none |
| 2.8(b) | ℤ, f(0) = 0, f(x) = x² + 1; f = \|x\| | upper law: 2x² + 2y² + 2 ≤ 2x² + 2y² + 4, and 4x² + 1 ≤ 4x² + 4 at y = x; 4f(1) − B ≤ f(2) iff B ≥ 3; iterates x² + 4⁻ⁿ → x²; f − 3 ≤ x² ≤ f. For \|x\|: iterates \|x\|/2ⁿ → 0 and no B works | hypotheses are used; lower bound needed | none |
| 3.9(e) and its Check | N + λ² with λ additive, λ(P) ≠ 0 | exp(−λ(nP)²) = exp(−n²λ(P)²) → 0 while δ(nP)/ρ(nP) ≤ C | the comparison with ρ_w excludes the variant | none |
| 3.10(a)–(c) | y² = x³ + 1, P = (2, 3) over 3; y² = x³ − 7x + 10, P = (1,2), Q = (2,2) over 5 | 2P = (0, 1); \|12\|₃ = \|6\|₃ = 1/3, c_w(P) = 1/3 ≥ \|Δ\|₃ = 1/27, c_w(P)ρ(2P) = 1/3 = \|2y\|ρ⁴. Second curve: m = 0, P + Q = (−3, −2), P − Q = (13, 46), all ρ = 1; 1/ρ(P + Q) = max(1, 0) = 1; \|x(P) − x(Q)\| = 1 ≤ 1·1 | the max form is right at slope 0 | none |
| 3.10(e) | constants | B = log\|Δ\| from log c_w ≥ log\|Δ\|_w ≥ −log\|Δ\|; δ = ρ·exp(R − N) ∈ [ρ, \|Δ\|ρ]; δ²max(1, \|x\|) ∈ [1, \|Δ\|²] ⊆ [1/C, C] with C = \|Δ\|² ≥ 1 | constant \|Δ\|² suffices | none |
| 3.12(e) | H at P = 0 and P ≠ 0, x(Q) = 0 | P = 0: second term δ(Q)δ(−Q)/δ(Q)² = 1 > 0. P ≠ 0: by (d), δ(P + Q)δ(P − Q)/δ(Q)² = δ(P)²\|x(P)\|, so H = δ(P)²max(1, \|x(P)\|) | H continuous and positive on the compact torus | none |
| 3.13 | (a, b) = (0, 1) | Δ = −432, Δ² = 186624, n₀ ≥ 186625, C_geo ≥ 186625 + 0 + 1 + 1 = 186627; \|a\| + \|b\| = 1 ≤ C_geo | no hypothesis enters | none |
| 4.14(e) | s = 2, s = 1, thresholds | s³ + 2s⁴ = 40 ≤ 1024; 3s = 6 ≤ 16; 3s⁴ ≤ s¹⁰ iff s ≥ 3^(1/6) ≈ 1.20, 3s ≤ s⁴ iff s ≥ 3^(1/3) ≈ 1.44; at s = 1, 3 > 1 | the Check's "for s ≥ 3^(1/3)" is true for both | none |
| 4.14 comparison with Néron functions | ν = −log δ | δ(2P) = \|2y\|δ(P)⁴ from 1.1(e) and N(2P) = 4N(P); \|2ν − log max(1, \|x\|)\| ≤ log s_w | doubling equation and bounded comparison as stated | none |
| 4.15(b)–(d) | exponents with N(x + y) = N(x) + N(y) + ⟨x, y⟩ | translate: dN(x) + dN(y) + d⟨x, y⟩ + ⟨x, z⟩ + ⟨y, z⟩ on both sides; pull: m²dN(x) + m⟨x, z⟩ on both; (c): N(x + z) − N(x) − ⟨x, z⟩ = N(z); (d) at d = 0: [z] = 0, W = 1, \|f\| = \|c₀\| | all laws hold | none |
| Addition, CanonicalModelsAndGonality §3.10 | s = 1, t = z, D = (z)_∞; s = 0; genus one with E = D | B(P) = D(P) + min(0, ord_P z) = 0, and for deg(E − D) ≥ 2g − 1: 2(deg E + 1 − g) − (deg E − deg D + 1 − g) = deg D + deg E + 1 − g = ℓ(D + E). s = 0: B = D + (t), L(E + (t)) = {c : tc ∈ L(E)}, kernel L(E) × 0. E = D: image 2 deg D − 1 < 2 deg D | exact; the non-principal condition is needed | none |
| Addition, HeightsRationalPointsAndObstructions §0.36 | ℤ, f = x² + 1 with A = −2, B = 3; A = −3 | x = y = 0 gives f(0) ≥ −A/2; y = x gives f(2x) ≤ 4f(x) + 3A/2; f(2x) − 4f(x) = −3 = −B = 3A/2; q = x² = f − B/3 = f + A/2; with A = −3 the hypothesis at 0 reads 2 ≤ 1 | bounds attained; Σ 4^(−n−1) = 1/3 | none |

**Sources: the seeded sample.** The manifest flags no locator as unverified. For the fifteen sampled targets I opened the cited file of OAI26lib at commit 25d68c0 and read the statements of the cited declarations; every declaration named on the fifteen `Locators:` lines (and on those of 2.7 and 3.11) exists in the file named.

| Target | Declarations read | What was compared |
| --- | --- | --- |
| 0.17 | EC/World.lean: v_rat_inf, v_rat_fin, v_int_unit, v_p, v_int_both, not_ultra, loss, loss_cases, v_add, v_sum, v_of_pow, v_phase; EC/MetricAt.lean: World.v_eps | n ≠ 0 in the two-sided bound; r ≥ 0 in the sum bound; ε at l with [l] = 0 |
| 1.1 | EC/Addition.lean: add_sigma', X, Y, X_cover, add_sigma, psi_pair, sec_X, sigma_double, eps_double, sec_Y, homogeneous | [u], [v] ≠ 0 in (a) only; (e) second identity under [u] ≠ 0, 2[u] = 0; Y = −ε on the lattice |
| 1.2 | EC/Zeta.lean: tail, zeta_near, Mild, Sec.withZeta, Sec.residue, Sec.diff_mul, diff_psi, sec_zeta_pair, Sec.zeta_pair | the identity of (a) near 0 with t = 0 included; defect n·f; [a] ≠ [b] |
| 1.3 | EC/Regular.lean: Regular.translate, Regular.pull, Ell, ell_of_sections, Ell.sections, ell_x, ell_y, ell_zeta, ell_zeta_sub, ell_slope | label z + d·u and factor φ(du, x); (n²d, nz); the hypotheses of (d) |
| 1.4 | EC/RR.lean: sample, exists_sample, finrank_space, rr, interpolation | [z] ≠ 0 at n = 0; d ≥ 0 with the exception; d > 0 for interpolation |
| 1.5 | EC/RR.lean: multiply, pencil_trick | no common zero, 0 < d, d ≤ e, [w] ≠ [z] if e = d |
| 1.6 | EC/Weierstrass.lean: weights, card_weights, xpow, ypow, weight_eq, sec_mon, mon_top, mon_lower, monMap_bijective, Sec.expansion | truncated subtraction; i ≠ 1; value (−1)^(b(d)) at 0; bijection for every d |
| 2.7a | EC/Disk.lean: chord_rule, rho_ultra | the source has the law on T² at a place over a prime only; the README says the statement over K is written here |
| 2.8 | EC/Quadratic.lean: Quadratic, tors, add_tors, exists_of_upper | f(0) = 0, the upper law, safe stable and sharp, B; f − B ≤ q ≤ f and q = f on safe points |
| 3.9 | EC/MetricAt.lean: ExactAt, MetricAt, MetricAt.mono | the seven fields; the x-bound for P ≠ 0; exactness never at an archimedean place |
| 3.10 | EC/FiniteMetric.lean: slope_norm, dx_mul, chordal_upper, correction_upper, correction_exact, correction_lower, correction_of_ne, raw_double, raw_le_double, raw_add, finite_metric | (a) as an identity of inverses with max; P ≠ 0 in (c); constant \|Δ\|² with Δ real |
| 3.12 | EC/ArchMetric.lean: archQuad, archMetric, archFactor, arch_compare, arch_chord, arch_x, arch_transport, arch_metric | F continuous, F(0) = 1, F ≥ 0; one constant before the quantifier over g in (g) |
| 3.13 | EC/MetricExists.lean: exists_geo | the model is the only input; no hypothesis |
| 4.14 | EC/Metric.lean: StandardAt, slack, slack_basic, slack_max, delta_compare, delta_small, chordal, v_psi, v_coeff, delta_xy, slope_three, X_bounds, Y_bound | slack 1 exactly over good primes; exponents 5 and 2; P, Q, P + Q ≠ 0 for the slope |
| 4.15 | EC/Weight.lean: weight, weight_translate, weight_pull, weight_pow, cost_psi, cost_psi_ratio, cost_factor, cost_bound_factor | z + d·y; m²d and m·z; c > 0 for f ≠ 0, c ≥ 0 with max(d, 0) points otherwise |

The manuscript locators of the comparison were read in the cached texts: OAI26BSD §3.2 (p. 24), Definitions 3.4–3.6 (p. 25), Theorem 3.7 (p. 25, running onto p. 26), §3.2.2 (p. 26), §3.2.3 (p. 27), §3.2.4 (p. 28); OAI26TSF §2.2 and Definition 2.7 (p. 20), Definition 2.9 (p. 22). Items 3, 4, 5 and 7 of the comparison describe what those passages say.

**Pinned libraries.** Each backticked library name of the README and of the units was resolved at the pins; all exist. Opened in particular: `addOrderOf_nsmul_eq_zero` is the additive form generated from `pow_orderOf_eq_one` (`Mathlib/GroupTheory/OrderOfElement.lean`); `IsCompact.exists_bound_of_continuousOn` is the additive form generated in `Mathlib/Analysis/Normed/Group/Bounded.lean`; `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord` (`TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Depth.lean`) takes `k ≠ 0` and gives "`P = 0` or `exp k ^ 2 ≤ v(x(P))`", over the integers of an adic completion with the base change elliptic, as the README's comparison says; `TauCeti.tateLimit`, `TauCeti.abs_tateLimit_sub_le` (bound `C/(d − 1)`, so `B/3` at `d = 4`) and `TauCeti.tateLimit_comp` (`TauCeti/NumberTheory/Height/TateLimit.lean`) are as the Compare of 2.8 uses them, and none of them states that the limit is quadratic; `IsNonarchimedean`, `AbsoluteValue`, `WeierstrassCurve.IsShortNF`, `WeierstrassCurve.Affine.Point`, `WeierstrassCurve.Affine.slope`, `WeierstrassCurve.Affine.addX`, `WeierstrassCurve.Affine.addPolynomial_slope` and `WeierstrassCurve.Affine.Point.add_some` are in the Mathlib files the first review lists. The fourteen Tau Ceti file paths of the supplier contracts exist. The near-matches listed for the three declarations (ultrametric norms on seminormed groups, closed-ball subgroups of an ultrametric group) are about a group that already carries an ultrametric norm; none states the disc law on the points of a Weierstrass curve.

**Duplication and ownership.** No second copy: the roadmap is not on main and no open pull request changes it. The objects of Layers 1, 3 and 4 live on Part I's theta data and have no other owner. The lattice sigma function, its laws, the dimension of theta spaces, Liouville's theorem, Tate's limit and the reduction filtration are cited from their owners, not restated. The two additions are not stated by their suppliers on main: `TauCetiRoadmap/CanonicalModelsAndGonality/README.md` names the pencil trick once, in the route of §3.7, and its Layer 3 ends with §3.9; `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md` has no upper-parallelogram statement, and its Layer 0 ends with §0.35. Neither README on main has a section 3.10 or 0.36, or cites one, and the search of the open pull requests that change those two roadmaps finds neither id. A design on the board (EllipticCurveTorsorPoints) plans a section of HeightsRationalPointsAndObstructions at the same place; if both are written, the second to merge renumbers its addition and its citations.

Overlap check: read EllipticCurveEnvironments, EllipticFunctionsLiouvilleTheory, SpecialFunctionsJacobiElliptic, RankAndOrderOfVanishing, ThetaFunctionsAndUnitsOfCMLattices, AbelianSchemesWithThetaStructuresAndTheirCohomology; theta data, sections, coordinates, places and the metric-datum interface: EllipticCurveEnvironments; lattice elliptic functions, Liouville, Hermite: EllipticFunctionsLiouvilleTheory; σ laws and theta-space dimensions: ThetaFunctionsAndUnitsOfCMLattices; Frobenius' formula: AbelianSchemesWithThetaStructuresAndTheirCohomology; nothing shared with the other two. The integer bounds and the loss factor of 0.17 are stated again in §4.10 of the design of LocalDifferentsThroughEmbeddings, a roadmap later in the merge order; the owner is this roadmap, and the citation is that design's to make.

**Suppliers and order.**

```text
depcheck: 167 roadmaps, 977 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against ade3dc52756a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every `*Needs:*` item that cites another roadmap, resolved now (Part I at the head of its open pull request, the others on main):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.17 | EllipticCurveEnvironments §1.3 | yes, line 86 at its open head | yes | phase with root-of-unity values, pairing χ_n |
| 0.17 | EllipticCurveEnvironments §2.5 | yes, line 146 at its open head | yes | theta data, σ, ε, μ, lead, ζ, S(d, z) |
| 0.17 | EllipticCurveEnvironments §4.11 | yes, line 327 at its open head | yes | places, good primes (p ≥ 5, p ∤ 4a³ + 27b²), metrized theta models |
| 1.1 | EllipticCurveEnvironments §2.4 | yes, line 122 at its open head | yes | θ odd, simple zeros on Λ_τ, θ′(0) = 1, periods of L |
| 1.1 | EllipticCurveEnvironments §2.5 | yes, line 146 at its open head | yes | theta data, σ, ε, μ, lead, ζ, S(d, z) |
| 1.1 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 1.1 | EllipticCurveEnvironments §2.7 | yes, line 199 at its open head | yes | division, gluing, factorisation, "generically" |
| 1.1 | EllipticCurveEnvironments §3.8 | yes, line 238 at its open head | yes | x = ℘/s², y = ℘′/(2s³), cubic, chord law, slope |
| 1.1 | ModularCurvesPartII §1.4a | yes, main, line 254 | yes | σ entire, odd, σ′(0) = 1, quasi-periods, Legendre relation |
| 1.1 | SpecialFunctionsLame §5.1 | yes, main, line 686 | yes | σ′/σ = ζ off the lattice (stated in its text on the σ-form) |
| 1.1 | ThetaFunctionsAndUnitsOfCMLattices §6.1 | yes, main (under ShortGRH), line 1405 | yes | clause (c): addition and duplication laws of σ_W |
| 1.1 | EllipticFunctionsLiouvilleTheory §2.1 | yes, main, line 219 | yes | an entire function with every lattice vector as period is constant |
| 1.2 | EllipticCurveEnvironments §2.4 | yes, line 122 at its open head | yes | θ odd, simple zeros on Λ_τ, θ′(0) = 1, periods of L |
| 1.2 | EllipticCurveEnvironments §2.5 | yes, line 146 at its open head | yes | theta data, σ, ε, μ, lead, ζ, S(d, z) |
| 1.2 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 1.2 | EllipticCurveEnvironments §2.7 | yes, line 199 at its open head | yes | division, gluing, factorisation, "generically" |
| 1.2 | EllipticCurveEnvironments §3.8 | yes, line 238 at its open head | yes | x = ℘/s², y = ℘′/(2s³), cubic, chord law, slope |
| 1.3 | EllipticCurveEnvironments §2.5 | yes, line 146 at its open head | yes | theta data, σ, ε, μ, lead, ζ, S(d, z) |
| 1.3 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 1.3 | EllipticCurveEnvironments §2.7 | yes, line 199 at its open head | yes | division, gluing, factorisation, "generically" |
| 1.3 | EllipticCurveEnvironments §3.8 | yes, line 238 at its open head | yes | x = ℘/s², y = ℘′/(2s³), cubic, chord law, slope |
| 1.4 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 1.4 | EllipticCurveEnvironments §2.7 | yes, line 199 at its open head | yes | division, gluing, factorisation, "generically" |
| 1.5 | EllipticCurveEnvironments §2.7 | yes, line 199 at its open head | yes | division, gluing, factorisation, "generically" |
| 1.6 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 1.6 | EllipticCurveEnvironments §2.7 | yes, line 199 at its open head | yes | division, gluing, factorisation, "generically" |
| 2.7 | EllipticCurveEnvironments §1.1 | yes, line 43 at its open head | yes | torus, norm, lifts, grids |
| 2.7 | EllipticCurveEnvironments §3.8 | yes, line 238 at its open head | yes | x = ℘/s², y = ℘′/(2s³), cubic, chord law, slope |
| 2.7 | EllipticCurveEnvironments §3.9 | yes, line 263 at its open head | yes | chord slopes, discriminant identity, clause (f) for coefficients in a field |
| 2.7 | EllipticCurveEnvironments §3.10 | yes, line 291 at its open head | yes | theta model, additive action with x(g·P) = g(x(P)) |
| 2.7 | EllipticCurveEnvironments §4.11 | yes, line 327 at its open head | yes | places, good primes (p ≥ 5, p ∤ 4a³ + 27b²), metrized theta models |
| 2.7a | EllipticCurveEnvironments §3.9 | yes, line 263 at its open head | yes | chord slopes, discriminant identity, clause (f) for coefficients in a field |
| 3.9 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 3.9 | EllipticCurveEnvironments §3.10 | yes, line 291 at its open head | yes | theta model, additive action with x(g·P) = g(x(P)) |
| 3.9 | EllipticCurveEnvironments §4.11 | yes, line 327 at its open head | yes | places, good primes (p ≥ 5, p ∤ 4a³ + 27b²), metrized theta models |
| 3.10 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 3.10 | EllipticCurveEnvironments §3.8 | yes, line 238 at its open head | yes | x = ℘/s², y = ℘′/(2s³), cubic, chord law, slope |
| 3.10 | EllipticCurveEnvironments §3.9 | yes, line 263 at its open head | yes | chord slopes, discriminant identity, clause (f) for coefficients in a field |
| 3.10 | EllipticCurveEnvironments §4.11 | yes, line 327 at its open head | yes | places, good primes (p ≥ 5, p ∤ 4a³ + 27b²), metrized theta models |
| 3.11 | EllipticCurveEnvironments §1.1 | yes, line 43 at its open head | yes | torus, norm, lifts, grids |
| 3.11 | EllipticCurveEnvironments §1.3 | yes, line 86 at its open head | yes | phase with root-of-unity values, pairing χ_n |
| 3.11 | EllipticCurveEnvironments §2.5 | yes, line 146 at its open head | yes | theta data, σ, ε, μ, lead, ζ, S(d, z) |
| 3.11 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 3.11 | EllipticCurveEnvironments §3.10 | yes, line 291 at its open head | yes | theta model, additive action with x(g·P) = g(x(P)) |
| 3.12 | EllipticCurveEnvironments §1.1 | yes, line 43 at its open head | yes | torus, norm, lifts, grids |
| 3.12 | EllipticCurveEnvironments §2.4 | yes, line 122 at its open head | yes | θ odd, simple zeros on Λ_τ, θ′(0) = 1, periods of L |
| 3.12 | EllipticCurveEnvironments §2.5 | yes, line 146 at its open head | yes | theta data, σ, ε, μ, lead, ζ, S(d, z) |
| 3.12 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 3.12 | EllipticCurveEnvironments §3.8 | yes, line 238 at its open head | yes | x = ℘/s², y = ℘′/(2s³), cubic, chord law, slope |
| 3.12 | EllipticCurveEnvironments §3.10 | yes, line 291 at its open head | yes | theta model, additive action with x(g·P) = g(x(P)) |
| 3.13 | EllipticCurveEnvironments §3.10 | yes, line 291 at its open head | yes | theta model, additive action with x(g·P) = g(x(P)) |
| 3.13 | EllipticCurveEnvironments §4.11 | yes, line 327 at its open head | yes | places, good primes (p ≥ 5, p ∤ 4a³ + 27b²), metrized theta models |
| 4.14 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 4.14 | EllipticCurveEnvironments §3.8 | yes, line 238 at its open head | yes | x = ℘/s², y = ℘′/(2s³), cubic, chord law, slope |
| 4.14 | EllipticCurveEnvironments §4.11 | yes, line 327 at its open head | yes | places, good primes (p ≥ 5, p ∤ 4a³ + 27b²), metrized theta models |
| 4.15 | EllipticCurveEnvironments §2.6 | yes, line 177 at its open head | yes | products of sections, σ(l + x) = μσ, D σ(l) = ε(l) |
| 4.15 | EllipticCurveEnvironments §2.7 | yes, line 199 at its open head | yes | division, gluing, factorisation, "generically" |
| 4.15 | EllipticCurveEnvironments §4.11 | yes, line 327 at its open head | yes | places, good primes (p ≥ 5, p ∤ 4a³ + 27b²), metrized theta models |
| HeightsRationalPointsAndObstructions addition 0.36 | HeightsRationalPointsAndObstructions §0.18 | yes, main, line 384 | yes | Tate's limit for d > 1 under \|f(φs) − d f(s)\| ≤ C, bound C/(d − 1), f̂∘φ = d·f̂ |

The unit added to CanonicalModelsAndGonality cites no roadmap section: its needs are Tau Ceti's Riemann–Roch spaces and `dim_eq_degree_of_genus_eq_one`, which exist at the pin, and it is written with the supplier's standing names `hF` and `hex`. The comparison-only citations were resolved as well: ThetaFunctionsAndUnitsOfCMLattices §1.2 (its clause (a) is the dimension m), AbelianSchemesWithThetaStructuresAndTheirCohomology §1.2, SpecialFunctionsTheta §1.5, EllipticFunctionsLiouvilleTheory §3.1, ModularCurves §1.3, EllipticCurves §§1.10 and 4.2, CanonicalModelsAndGonality §3.7, HeightsRationalPointsAndObstructions §§0.18, 0.21, 0.23 and 0.24: each heading exists on main with that subject. No upward or cyclic citation; the roadmaps named under Downstream consumers and in the Summary (Part III, the EllipticCurveTorsorPoints family, AmbientAbelianVarietiesPartIII, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) exist as packages on the board or as open roadmaps, and none is cited as a supplier. `metadata.toml` has `core = true` under `math.NT`, which fits.

**The additions as statements.** Both units stand at the end of their layer, in the form of the layer's last unit (a `###` heading with the next free id), with a needs line and no record line, no gap wording and no source line; each derives its statement in its own route from what its needs line cites. Each is stated in the supplier's generality (any function field, any divisors D and E, s and t not both zero, with the base divisor; any abelian group and real A, B), not in this roadmap's case. The Lean of the first elaborates at the end of the supplier's file (exit 0, `sorry` warnings only); the second supplier's file carries no Layer 0 signatures, so no declaration is owed there.

**Downstream use.** The statements are the three the Summary and the consumers name.

Downstream use: every theta model underlies a metrized theta model with unique δ_w, N_w, 6 clauses: theta model → EllipticCurveEnvironments §3.10(c); place of ℂ and metrized theta model with its six laws → EllipticCurveEnvironments §4.11(a), (c); metric over a prime with constant \|Δ\|² → 3.10(e); metric at every archimedean place with one constant → 3.12(g); one natural C_geo above both and above \|a\| + \|b\| → 3.13 with 3.9(d); uniqueness → 3.9(e), 4.14(g).

Downstream use: \|f(x)\|_w / W(d, z, x) = c·∏ δ_w([x] − P_i) for f ∈ S(d, z), 5 clauses: S(d, z) → EllipticCurveEnvironments §2.5; factorisation of a nonzero section → EllipticCurveEnvironments §2.7(b); N_w quadratic with bilinear polar → 2.8(a), 4.15(a); the weight and its product law → 4.15(b); one factor ψ_a → 4.14(d), 4.15(c).

Downstream use: ρ(P + Q) ≤ max(ρ(P), ρ(Q)) on the points of y² = x³ + ax + b over a nonarchimedean valued field, 5 clauses: field with absolute value → Mathlib `AbsoluteValue`; nonarchimedean → Mathlib `IsNonarchimedean`; the curve and \|a\|, \|b\| ≤ 1 → `WeierstrassCurve.IsShortNF` with the two bounds; the group of points → `WeierstrassCurve.Affine.Point`; ρ → `discFunction`. The statement is in `Suggested.lean` and elaborates; it needs `[DecidableEq K]` for Mathlib's addition, which the README's supplier contract mentions.

**Filed text.** Compared section by section with the filed text of board issue 42588: §§1–15 are carried as 1.1–1.6, 2.7, 2.8, 3.9–3.13, 4.14, 4.15 with every hypothesis, constant and status (T1 throughout, §4(c) and §8(a) by citation), and §16 as the eight items of "Relation to the manuscripts". §10 carries the two corrections of the design rounds that the reports of the earlier rounds record (the identity 1/ρ(P + Q) = max(1/ρ(P), \|m\|) used in the route of (b) in place of a minimum with a division by zero, and the origin in (d)–(e)); I recomputed the first on the zero-slope pair above. The filed citation of LocalDifferentsThroughEmbeddings §10 for the integer bounds is carried as 0.17: that roadmap is later in the merge order, and the accepted plan states these facts here, with a sentence saying where they belong. The filed additions "to §3.7" and "to §0.18" are written as new sections at the end of those layers, §3.10 and §0.36, as additions must be. Beyond the filed text: 0.17, 1.1(g), 2.7a, 3.9(e), 4.14(g), further Checks and comparisons, the Lean signatures; each is reviewed above. The end goal of the filed "Why it matters" opens the Summary.

Filed text: 16 sections compared; departures: none

**Copyright and arrangement.** The sampled statements are restatements of Lean declarations in mathematical prose; nothing of the source's text is reproduced, and the formal library has no prose to follow. The four manuscript passages behind items 3, 4, 5 and 7 of the comparison share at most five consecutive words with the README ("the formal open unit disc", up to spelling, OAI26BSD line 1243). No table, figure or list of the sources is taken over. The Lean declarations are on Mathlib's points and Tau Ceti's function fields; no declaration of the source has their name, binders and statement. The source with the largest share is a folder of Lean files, which has no table of contents and no order; the README's sections correspond to its files (one file to one section, except that one file gives 1.4 and 1.5, two give 2.7, and 0.17 and 2.7a are the roadmap's own), as the filed text prescribes section by section. The order of the sections inside the layers is the order of the needs (1.3 needs 1.1 and 1.2; 1.5 needs 1.4; 1.6 needs 1.1 and 1.4; 3.10 needs 3.9; 3.12 needs 3.11; 3.13 needs 3.10 and 3.12; 4.15 needs 4.14), and the five layers group the files by what the existence theorem needs. I did not count this as following a source's contents; the fact is given to the human reviewers below.

Source independence: 24 passages compared with 4 sources (15 sampled statements, 4 manuscript passages, 5 further routes and docstrings), none shared; largest share OAI26lib, 17 of 26 locator groups; contents compared with OAI26lib (its files, which have no order): independent.

Research link: The addition law, theta-section calculus and metrics at all places are prerequisites of the elliptic transfer of OpenAI (2026), OAI26BSD §3.2 and Theorem 3.7, and are compared with the canonical metric of OpenAI (2026), OAI26TSF Definition 2.9; classical inputs are Weierstrass's σ and Tate's limit. Rests on the README and on those two passages as read.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematical collection's unrefereed formal statements and their research use. The targets concern complex analysis, algebraic curves and arithmetic heights. Their carriers and principal results occur in OAI26lib; the native generalizations use pinned curve and function-field mathematics. DLMF23 (23.6.9) supplies the additional classical sigma comparison.

## Not verifiable

- The cached text of DLMF §23.6 names equation (23.6.9) and its subsection but does not carry the displayed formula. The clause 1.1(g) was checked by its own route and by the Legendre relation (row 1.1(g) above), not against the display.
- The collection's Lean development was read as text at commit 25d68c0 and not built; "proved in the collection's Lean development" is the filed status and was not re-established.
- The numerical witnesses at τ = 0.3 + 1.1i (Conventions; Checks of 1.1) were not recomputed this round; the first review's table carries their values, and the identities behind them are rederived in rows 1.1 above.
- Part I is a roadmap in an open pull request; its sections were read at that head and may move before it merges.

Automatic checks set aside as false positives: the two citations reported as found nowhere, CanonicalModelsAndGonality §3.10 and HeightsRationalPointsAndObstructions §0.36, are the sections this package adds; both units were read and their places and ids checked.

## Source issues

- none

## For the human reviewers

- Arrangement: the README's sections correspond file by file to the Lean files of OAI26lib (folder RankCircuits/EC), as the filed text prescribes; the files have no order of their own. The repository's licence is Apache-2.0.
- Ownership: §4.10 of the accepted design of LocalDifferentsThroughEmbeddings (`packages/LocalDifferentsThroughEmbeddings/design/README.md`) states the facts of this package's 0.17; it is later in the merge order and should cite 0.17.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6c3ec3eeaa8e4959b22a6a9b9162dd06d480564d", "job": "REV-PKG-EllipticCurveEnvironmentsPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
