# Review of RankAndOrderOfVanishing (pull request #7620 at 55e1006)
**Verdict:** needs changes

**Summary.** Needs changes for one supplier citation; I found no mathematical error. Every instance I computed against the bridge (1.2), the comparison with Tau Ceti's weak Birch–Swinnerton-Dyer predicate (2.4), coefficient-form modularity (3.2), the uniform prime count (4.1) and the conditional rank equality (Layer 6) agreed with the text, the sampled locators in the OpenAI manuscripts and formal library are where the README puts them, and `Suggested.lean` elaborates with `sorry` as its only warning. The finding: 4.1 (c) takes `P(1/2)` from GeneralizedRiemannHypothesisFromWindowBounds §6.4, which open pull request #3027 deletes, while §5.2 of the same roadmap gives a citation that survives whichever merges first. No small corrections or format notes; one licence question is left for the human reviewers.

## R01 (P2) — 4.1 (c) takes `P(1/2)` from GeneralizedRiemannHypothesisFromWindowBounds §6.4, a section that open pull request #3027 deletes

When #3027 merges, the only stated source of `P(1/2)` points at nothing, and with it 6.3 (b) and the summary's "with it, the first assumption is discharged"; the supplier edge on 4.1's *Needs:* line no longer resolves. The README cites the section in 4.1 (c), line 599 ("GeneralizedRiemannHypothesisFromWindowBounds §6.4 states `θ(y) − y = O(√y log² y)` with no hypothesis"), on the *Needs:* line of 4.1 (lines 624–625), in Layer 4's Dependencies (634–635), in the scope list (923–924) and in the supplier contract (1045–1048); the module docstring of `Suggested.lean` (lines 35–38) and the pull request's dependency list repeat it. At #3027's head GeneralizedRiemannHypothesisFromWindowBounds stops at Layer 5 (§§5.1–5.3): its Layer 6, prime counts included, moves to the new roadmap ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (§2.1 there), and neither README maps the old ids to the new ones. The same head keeps GeneralizedRiemannHypothesisFromWindowBounds §5.2 (`RiemannHypothesis` as a theorem) and RiemannHypothesisStatementsAndConsequences §9.9 with its clause that under `RiemannHypothesis` `Chebyshev.theta x − x = O(√x log² x)`.

The smallest change derives (c) from (b): "(c) `P(1/2)` holds: by (b), with `RiemannHypothesis` from GeneralizedRiemannHypothesisFromWindowBounds §5.2", with §5.2 written in place of §6.4 at the other places listed. That citation holds on main and at #3027's head alike. Citing ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §2.1 instead would make #3027 a prerequisite of this pull request.

## Verified sound

| Statement | Instances tried | Values computed (README / mine) | Result | Change |
|---|---|---|---|---|
| 1.1 meromorphic continuations | `a = n!`; `a = δ₀`; `a ≡ 1` | `n!`: σ_a=+∞, LSeries≡0, order ∞; δ₀: LSeries≡0; ζ: orders −1 at 1, 0 at 0 (ζ(0)=−1/2), 1 at −2 | holds | none |
| 1.2 (a) (M) ⇒ (C), (V_τ) | ζ at `z₀ = 0`; τ < σ_a | (C) on ℂ∖{1}, order 0; any convex U ∋ 0 with a half-plane contains 1 = (1−t)p, so (V_τ) vacuous for every n | holds | none |
| 1.2 (b) first clause | prime zeta at `z₀ = 2` | (C): series on Re s>1, P(2)≈0.4522>0, n=0; (M) fails: P−log(1/(s−1)) bounded at 1⁺, below any pole's growth | hypothesis needed, stated | none |
| 1.2 (b) second clause | 11a1 coefficients, τ = 0, 3/2 | τ=0<σ_a=3/2: pair ≡0 on strip, contradicts L(2)≠0, so vacuous; τ=3/2: n=0 only (L(1)≈0.2538); `↑τ<⊤` excludes σ_a=⊤ | holds | none |
| 2.1 Euler product | 11a1 at 2, 11; s = 2 | #Ẽ(𝔽₂) = 5, a₂ = −2; 1/(1+2T+2T²) = 1−2T+2T²+0T³−4T⁴; factors 8/13, 121/120; a₁₂₁ = 1 vs −10 | holds | none |
| 2.2 L-functions | 11a1 `E.LSeries` | p≡1 (5) ⇒ a_p≡2 (5), Σ‖a_n‖/n=∞, so LSeries=0 on Re s<1 but not at 2: not entire | holds | none |
| 2.3 rank statements | rk = ℵ₀ (hypothetical); 389a1 | frk = 0; Lower true, Upper and RI false; (−1, 1): 1+1 = 2 = −1+1+2; (0, 0) on curve | holds | none |
| 2.4 comparison (Lean iff) | 11a1, 37a1; σ_a = +∞ | orders 0, 1 = ranks 0, 1; σ_a = +∞ makes HM false, not vacuous; `Module.finrank_eq_rank` needs only `Module.Finite` (Mordell–Weil) | holds | none |
| 3.1 coefficient form | 11a1 | c(4)=(−2)(−2)−2·1=2=a₄; c(16)=−4; c(121)=1 (d₁₁=0); W₁₁²=−11·I acts by 11²·11⁻²=1; no-|det| variant forces f=121f | holds | none |
| 3.2 from the newform | 11a1, 32a2, 37a1 | f=η²(z)η²(11z): f(−1/11z)=−11z²f(z), so f∣W=−f, w=+1; 32a2: t₂=0, v₂=5; 37a1: t₃₇=−1, v=1; Li: max(1,0)=1 | holds | none |
| 4.1 (a) prime count | y = 1, 2; σ = 1 | y=1: 1≤C; y=2: 2−log 2=1.3069 vs √2(1.6931)²C=4.0542C; σ=1: ‖θ−y‖≤y; log² variant is 0 at y=1 | holds | none |
| 4.1 (c) | main vs #3027 head | main §6.4: θ − x = O(√x log² x) unconditionally; #3027: Layer 6 gone, §5.2 and the RH clause of RHSC §9.9 kept | citation breaks | R01 |
| 5.1 radial bound | 37a1; simple pole | x·L′/L(1+x) → 1; with −L′/L the limit −1 fails c = 1/2; pole: → −1 fails c = −1/2 at r = 0 | holds | none |
| 5.2 ZF ⇔ RH for Λ | 11a1; s = 0, −k | Λ(0) = wΛ(2) = w·11(2π)⁻²L(2) ≠ 0 vs Γ(0) = 0; L(−k) = 0; Λ(1) = 0.52786·0.25384 = 0.13399 | holds | none |
| 5.3 arithmetic joint | E with no L-function; 11a1, 37a1 | 5.1 (b) step uses 2.2 existence, which the text cites; GZK: 0 ≤ 0, 1 ≤ 1; no refereed RH for any L(E, s) | holds | none |
| 5.4 short-model joint | 37a1 | (8y+4)² = 64(x³−x)+16 = X³−16X+16 at X = 4x; 4(−16)³+27·16² = −9472; (0,0) ↦ (0,4): 16 = 16 | holds | none |
| 6.1 upper bound | 11a1, s = 2 | good factor 1 − a_p/p² + p⁻³ > 0 since ‖a_p‖/p² ≤ 2p^(−3/2) ≤ 0.71 | holds | none |
| 6.2 lower bound | u = 1/2, u = 2; m = 0 | Mathlib a₄′ = u⁻⁴a₄: (1/16)·16 = 1, (1/64)·64 = 1; u = 2 gives 1/256; Δ′ = u⁻¹²Δ; m = 0: empty family | holds | none |
| 6.3 rank equality, Lean (c) and README (b) | 11a1, 37a1, 389a1, 5077a1 | ranks/orders 0/0, 1/1, 2/2, 3/3; (b) (drop `hP`) elaborates in a probe file | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) | yes | yes: local polynomials at every ℓ, transport to ℚ_ℓ, prime-power recurrences | title kept at #7218, #4629 |
| 2.1 | EllipticCurveModularity Layer R29.6 (*Elliptic coefficient summability*) | yes | yes: summable on Re s > 3/2, every number field | |
| 2.1, 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes: product over primes of 𝓞_K, nonzero, positive for real s > 3/2 | |
| 2.2, 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes: convex continuations; entire one over ℚ | |
| 2.2, 3.2, 5.2 | EllipticCurveModularity Layer R29.6 (*Continuation…*, *The three equivalent modularity formulations*) | yes | yes: Λ entire, w = ±1, Λ(s) = wΛ(2−s); newform with A_n = a_n | sign = eigenvalue of −W_N |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §§3.4, 3.7 | yes | yes: analytic rank = toNat of order; weak assertion over every continuation | order finite by §3.4 |
| 2.4 | EllipticCurves Layer 6, EllipticCurves §7.3 | yes | yes: Mordell–Weil (Tau Ceti `fg_point_of_numberField`); statement-only BSD | |
| 2.4 | EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*) | yes | yes: unconditional entire continuation of Λ(E, s) over ℚ, so the L-function of 2.2 exists for (c) and (d) | used through 2.2; same unit as the 2.2 row |
| 3.2 | EllipticCurveModularity Layer R29.3 (*The newform of an elliptic curve*) | yes | yes: F_E of level N_E, trivial character | R29.3.5 at #4629 |
| 3.2 | EllipticCurves Layer 3 | yes | yes: Hasse bound (Tau Ceti `hasse_bound`) | |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes: `ZeroFreeRightOf` by meromorphic order | |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes | yes: at ℚ, θ − x = O(x^σ log² x), absolute constant; O(√x log² x) under RH | |
| 4.1 (c) | GeneralizedRiemannHypothesisFromWindowBounds §6.4 | yes on main | yes | absent at #3027's head: R01 |
| Checks of 2.1–2.3, 5.2, 6.3 | EllipticCurvePeriodsAndModularParametrizations §3.4, worked examples `389.a1`, `5077.a1` | yes | yes: L(11a1, 1) ≈ 0.2538419, 37a1 order 1; ranks 2, 3 | |
| Checks of 2.4, 5.3, 5.4 | ArithmeticStatisticsPartVI Layer 4 (*Heegner logarithm and low rank*) | yes | yes: analytic rank ≤ 1 gives the same algebraic rank | |

- Source locators checked against the text: 15 sampled targets; OAI26BSD Theorem 1.1 and §1 (p. 1), §1.1 and Theorems 1.2–1.3 (p. 2), [36, Corollary 1.4] (p. 4), *Organization of the proof* (p. 11), Theorems 12.1, 13.6, 14.3, 15.1 (pp. 756, 796, 828, 873), Corollaries 16.1–16.9 (pp. 889–892); OAI26RHE Theorem 1.1 (p. 1), Corollary 1.4 (p. 3); 31 OAI26lib and OAI26CC declaration names in 22 files at 25d68c0, all present and as described.
- Library declarations opened at the pins: 14 Tau Ceti (`LSeries.IsContinuationOn`, `LSeries.HasEntireExtension` and two lemmas, `WeakBirchSwinnertonDyer`, `ZeroFreeRightOf`, `eventuallyEq_of_meromorphic_of_eqOn_halfPlane`, `frickeGL`, `qExpansion_coeff_prime_ne_zero_iff`, `shortCurve_a₄_a₆`, `smul_shortCurve`, `Affine.Point.addEquivVariableChange`, `atkinLehnerNormalizer_weight_two`) and 10 Mathlib (`localPolynomial`, `LFunction`, `LSeries`, `minimal`, `slash_def`, `finrank_eq_rank`, `le_rank_iff`, `theta_le_log4_mul_x`, `eulerProduct_hasProd`, `isPathConnected_compl_of_one_lt_rank`); no Euler product over `Nat.Primes` or zero-free prime count exists at the pin, so 2.1 and 4.1 duplicate nothing.
- Cross-roadmap citations resolved: 14 (table above), on main and at the heads of #3027, #7218 and #4629.
- Dependency check: `depcheck: 54 roadmaps, 186 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7aa8c96fd2d4`.
- Full gate: every key 0 except the dependency step, `NOT IN ORDER: RankAndOrderOfVanishing` (set aside below).
- Elaboration: `lake env lean` on `Suggested.lean`, 7 `sorry` warnings, nothing else; `#check @name` of all 23 declarations matches the README statements, no binder lost.
- Padding probe: `simp` with the definitions unfolded leaves goals for 3.2, 4.1 (a) and 2.4; no headline closes by one tactic.
- Copy check: no 8-word run shared with 13 cached OpenAI texts beyond the manuscript title and Lean-forced statement shapes.

Downstream use: 6.3 (b), from README §6.3 and the summary, 11 clauses: E elliptic over ℚ → Mathlib `WeierstrassCurve`, `IsElliptic`; L-function → 2.2 (`IsLFunction`, Mathlib `localPolynomial`, `HasProd`); exactly one → 2.2 ← EllipticCurveModularity Layer R29.6, EllipticCurvePeriodsAndModularParametrizations §3.3; ord(L, 1) ∈ ℕ → 2.2, Mathlib `analyticOrderAt`; rk(E) → Mathlib `Module.rank`; RB, ZF, Rad → 5.1; `P(1/2)` → 4.1 (c) ← GeneralizedRiemannHypothesisFromWindowBounds §6.4 (R01; §5.2 and RiemannHypothesisStatementsAndConsequences §9.9 survive); coefficient-form modularity → 3.2 ← EllipticCurveModularity Layers R29.3, R29.4, R29.6 and Tau Ceti's newform API; short models → 6.2 ← Mathlib `exists_variableChange_isShortNF`, Tau Ceti `smul_shortCurve`, `Affine.Point.addEquivVariableChange`; Lower → 6.2, Mathlib `Module.le_rank_iff`; HM and the weak predicate → 2.4 ← Tau Ceti `WeakBirchSwinnertonDyer`, `fg_point_of_numberField`.

Downstream use: 2.4 (b)–(d), from the summary and *Downstream consumers*, 6 clauses: HM → 2.3 (Mathlib `Meromorphic`, `meromorphicOrderAt`, `Module.finrank`); weak predicate → Tau Ceti `WeakBirchSwinnertonDyer`; RI → 2.3; passage between readings → 1.2; L-function existence → 2.2 ← EllipticCurveModularity Layer R29.6; rk = frk → Tau Ceti `fg_point_of_numberField`, Mathlib `Module.finrank_eq_rank`.

Overlap check: read ZerosOfEllipticLFunctions (#7622), EllipticCurveModularity (main, #7218, #4629), CMRankZeroConverse, RiemannHypothesisStatementsAndConsequences and GeneralizedRiemannHypothesisFromWindowBounds (main, #3027). Completions of L(E, s) and the zero-free ⇔ Riemann-hypothesis equivalence: owner here (§5.2, earlier in the merge order); ZerosOfEllipticLFunctions §§2.1–2.2 state a variant for every level and sign and name this roadmap's §§2.1, 2.2, 5.2 with the difference. Entire continuation: EllipticCurveModularity Layer R29.6, cited. Prime counts: RiemannHypothesisStatementsAndConsequences §9.9, cited. CMRankZeroConverse's analytic-rank and nonvanishing predicates serve its converse theorems; nothing shared.

Source independence: 21 passages compared with 4 sources (OAI26BSD, OAI26RHE, OAI26CC, OAI26lib in 13 files), none shared; largest share OAI26lib, 18 of 35 citations in the body; contents compared with OAI26lib's module layout under `lean/OAI/NumberTheory`: independent (Layers 1–2 have no counterpart; Layers 3–6 follow the *Needs:* lines 5.3 → 4.1, 5.4 → 3.1, 4.1, 5.3 and 6.x → 5.x).

Research link: Layers 5–6 restate the rank-equality claims of OpenAI's December 2026 manuscripts (OAI26BSD Theorems 1.1–1.3; OAI26RHE Theorem 1.1, Corollary 1.4) and their formal library; Layer 3 is the modularity theorem (Wiles 1995; Breuil–Conrad–Diamond–Taylor 2001, as OAI26BSD p. 1 cites); Layers 1–2 tie them to Tau Ceti's weak Birch–Swinnerton-Dyer predicate. Rests on the README and OAI26BSD §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published, personal and fit tests: the joint and rank statements come from OAI26BSD, OAI26RHE and the openai/math library at 25d68c0, built on arithmetic tensor geometry (OAI26BSD p. 11). Field: number theory. CBirkbeck matches no author (OpenAI). Modularity: Wiles, Annals 141 (1995); BCDT, JAMS 14 (2001).

## Not verifiable

- Wiles 1995 and Breuil–Conrad–Diamond–Taylor 2001 were not opened: their venues come from OAI26BSD's bibliography ([59], [6], pp. 894–896); the README gives them no locator, and they serve only the `Scope:` line.

Automatic checks set aside as false positives: the full gate's dependency step reports the roadmap missing from the merge order because the order still lists it under its former name, RankAndOrderOfVanishingForRationalEllipticCurves (ZerosOfEllipticLFunctions likewise appears as TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions); the dependency check against the candidate order reports no problem.

## Source issues

- none

## For the human reviewers

- Licence: `MeromorphicRankStatement`, `InternalRankStatement`, `RankBound` and `RadialBound` in `Suggested.lean` state what openai/math (25d68c0) states as `WeakBSD` (`ComparatorChallenges/BSD.lean`, Apache-2.0 header), `BSD.MainStatement`, `HW.RankBound` and `HW.Radial` (`lean/OAI` files with no licence header), under other names.
