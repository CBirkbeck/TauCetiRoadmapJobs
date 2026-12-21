# Review of RankAndOrderOfVanishing (pull request #7620 at 8f1df4a)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired: 4.1 (c) now derives `P(1/2)` from 4.1 (b) with `RiemannHypothesis` from GeneralizedRiemannHypothesisFromWindowBounds §5.2, a section that exists with that statement on main and at the head of #3027. The whole roadmap was read again; every instance I computed against the bridge (1.2), the comparison with the weak Birch–Swinnerton-Dyer predicate (2.4), coefficient-form modularity (Layer 3), the prime count (4.1) and the conditional rank equality (Layers 5–6) agrees with the text. No small corrections and no format notes; one licence question and one note on what 6.3 (b) rests on are left for the human reviewers.

## Verified sound

Previous finding R01 (4.1 (c) cited GeneralizedRiemannHypothesisFromWindowBounds §6.4, which #3027 deletes): repaired. 4.1 (c) now reads "`P(1/2)` holds: (b), with `RiemannHypothesis` as a theorem (GeneralizedRiemannHypothesisFromWindowBounds §5.2)"; (b) carries the passage from the `O`-bound to one constant on `[1, ∞)`; the *Needs:* line of 4.1, Layer 4's Dependencies, the scope list, the supplier contract, the module docstring of `Suggested.lean` and the description's dependency list all say §5.2; no "§6.4" remains in the folder.

| Statement | Instances tried | Values computed (README / mine) | Result | Change |
|---|---|---|---|---|
| Conventions, Checks | 11a1 mod 2; s = 2 | affine points (0,0),(0,1),(1,0),(1,1): #Ẽ = 5, a₂ = 3 − 5 = −2; 1 + 2/4 + 2/16 = 13/8, factor 8/13; 121/120 | holds | none |
| 1.1 meromorphic continuations | `a = n!`; `a = δ₀`; `a ≡ 1` | σ_a = +∞ ⇒ LSeries ≡ 0, order ∞; δ₀: series never reads a(0), ≡ 0; ζ: −1 at 1, 0 at 0 (ζ(0) = −1/2), 1 at −2 | holds | none |
| 1.2 (a) (M) ⇒ (C), (V_τ) | τ ≥ σ_a; τ < σ_a; σ_a = +∞; ζ at z₀ = 0 | τ ≥ σ_a: U ∩ Ω convex, pair is a (C)-continuation; τ < σ_a: F ≡ 0 on strip ⇒ a(n) = 0, n ≥ 1, contradiction, vacuous; σ_a = +∞ excluded by (M) | holds | none |
| 1.2 (b) first clause | prime zeta, z₀ = 2; σ_a = +∞ | (C) n = 0 since P(2) > 0; (M) fails: P − log(1/(s−1)) bounded at 1⁺, neither bounded nor ≥ c/(s−1); σ_a = +∞: no U meets ∅, (C) false | hypothesis needed, stated | none |
| 1.2 (b) second clause | 11a1, τ = 0 and 3/2; a ≡ 0 for n ≥ 1 | τ = 0 < 1 ≤ σ_a: vacuous for every n; τ = 3/2: n = 0 only; pinned `HasEntireExtension` has σ_a < ⊤, so `σ_a ≤ τ` is satisfiable | holds | none |
| 2.1 Euler product | 11a1 at 2 and 11; Re s > 3/2 | 1/(1+2T+2T²): 1, −2, 2, 0, −4 ⇒ a₄ = 2, a₈ = 0, a₁₆ = −4; a₁₂₁ = 1 vs 1 − 11 = −10; abs(p^(−s)) < p^(−3/2) < p^(−1/2) | holds | none |
| 2.2 L-functions | 11a1 `E.LSeries` | p ≡ 1 (5): a_p ≡ 2 (5), nonzero; Σ 1/p over p ≡ 1 (5) diverges, so series is 0 on Re s < 1, nonzero at 2: not entire | holds | none |
| 2.3 rank statements | rk = ℵ₀ (hypothetical); 389a1 | frk = 0; Lower true, Upper and RI false; (−1, 1): 1 + 1 = 2 = −1 + 1 + 2; (0, 0): 0 = 0 | holds | none |
| 2.4 comparison (Lean iff) | E with L-function; pinned `WeakBirchSwinnertonDyer` | weak predicate = (C) at z₀ = 1, n = frk, on `(↑) ∘ E.LFunction`; HM ⇒ weak by 1.2 (a); converse by entire L; rk = frk needs Mordell–Weil | holds | none |
| 3.1 coefficient form | 11a1; N = 11 | c(4) = (−2)(−2) − 2·1 = 2; c(121) = 1·1 − 0 = 1; slash: N·(Nz)^(−2) f = N^(−1)z^(−2)f(−1/(Nz)); W_N² = −N·I acts by N²·N^(−2) = 1 | holds | none |
| 3.2 from the newform | 11a1, 37a1, 32a2 | 11a1: a₁₁ = 1 = w, Fricke −1; 37a1: a₃₇ = −1 = w, v₃₇ = 1; 32a2: t₂ = 0, v₂(32) = 5; t₂² = 4 ≤ 8 | holds | none |
| 4.1 (a), (b), (d) | y = 1, 2; σ = 1 | y = 1: 1 ≤ C, and `log²` variant gives 1 ≤ 0; y = 2: 2 − 0.6931 = 1.3069 vs 1.4142·1.6931² C = 4.054 C; σ = 1: abs(θ − y) ≤ max(θ, y) ≤ (log 4)y | holds | none |
| 4.1 (c) | main; head of #3027 | both: §5.2 states `RiemannHypothesis` as a theorem; RiemannHypothesisStatementsAndConsequences §9.9 has θ − x = O(√x log² x) under it | holds | repaired (was R01) |
| 5.1 radial bound | simple zero; simple pole; rk infinite | x·L′/L(1+x) → ord; zero: 1, `−L′/L` gives −1 < 1/2; pole: −1 < −1/2 fails r = 0; r = r₀ + 1 ≤ rk forces c ≤ r₀ for c < r₀ + 1: false | holds | none |
| 5.2 ZF ⇔ zeros of Λ on Re = 1 | 11a1; s = 0, −k | Λ(−k) = wΛ(2 + k) ≠ 0 while 1/Γ(−k) = 0 so L(−k) = 0; Gamma 0 = 0 in Mathlib; Λ(1) = 0.52786 × 0.25384 = 0.13399 | holds | none |
| 5.3 arithmetic joint | reductions | Rad ⇒ RB ∧ ZF (5.1 (a)); RB ∧ ZF ⇒ Rad needs an L-function, which 2.2 supplies and the text cites | holds | none |
| 5.4 short-model joint | 37a1 | (8y+4)² = 64(x³ − x) + 16 = X³ − 16X + 16, X = 4x; 4(−16)³ + 27·16² = −16384 + 6912 = −9472; (0,0) ↦ (0,4): 16 = 16 | holds | none |
| 6.1 upper bound | 11a1, s = 2 | existence, uniqueness, nonvanishing on Re s > 3/2 from 2.2; factors 8/13, 121/120 positive | holds | none |
| 6.2 lower bound | D = 2; m = 0 | u = 1/2: (1/16)·16 = 1, (1/64)·64 = 1; u = 2: 1/256; Δ(W_(A,B)) = −16(4A³ + 27B²) = u^(−12)Δ(E) ≠ 0; m = 0: empty family | holds | none |
| 6.3 (b), (c) | 11a1, 37a1, 389a1, 5077a1 | orders/ranks 0/0, 1/1, 2/2, 3/3; (b) without the prime-count hypothesis elaborates in a probe copy | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 (*The bad factors and all Dirichlet coefficients*) | yes | yes: every local factor, all coefficients, transport to `ℚ_p` | |
| 2.1 | EllipticCurveModularity Layer R29.6 (*Elliptic coefficient summability*) | yes | yes: summable on Re s > 3/2 | |
| 2.1, 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes: Euler product over primes of a number field, nonvanishing on Re s > 3/2 | |
| 2.2, 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes: convex continuations containing the half-plane and 1; entire one over ℚ | |
| 2.2, 2.4, 5.2 | EllipticCurveModularity Layer R29.6 (*Continuation and the functional equation*) | yes | yes: entire `N^(s/2)(2π)^(−s)Γ(s)L(E, s)`, `Λ(s) = wΛ(2 − s)`, `w = ±1` | sign is the eigenvalue of `−W_N` |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §§3.4, 3.7 | yes | yes: analytic rank; weak assertion over every convex continuation | |
| 2.4 | EllipticCurves Layer 6, EllipticCurves §7.3 | yes | yes: Mordell–Weil; statement of BSD over ℚ | |
| 3.2 | EllipticCurveModularity Layer R29.3 (*The newform of an elliptic curve*) | yes | yes: the attached newform, trivial character | |
| 3.2 | EllipticCurveModularity Layer R29.6 (*The three equivalent modularity formulations*) | yes | yes: newform of weight two with `A_n(F) = a_n(E)`, integer coefficients | |
| 3.2 | EllipticCurves Layer 3 | yes | yes: Hasse bound | |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes: `ZeroFreeRightOf` by meromorphic order | kept at #3027 |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes | yes: at ℚ, θ − x = O(x^σ log² x), absolute constant; O(√x log² x) under `RiemannHypothesis` | kept at #3027 |
| 4.1 (c) | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes: `RiemannHypothesis`, a theorem | kept at #3027 |
| Checks of 2.1–2.3, 5.2, 6.3 | EllipticCurvePeriodsAndModularParametrizations §3.4, worked examples `389.a1`, `5077.a1` | yes | yes: central value of 11a1, orders and ranks | Checks only |
| Checks of 2.4, 5.3, 5.4 | ArithmeticStatisticsPartVI Layer 4 (*Heegner logarithm and low rank*) | yes | yes: analytic rank at most one | Checks only |

- Source locators checked against the text: the 15 sampled targets; OAI26BSD Theorem 1.1 and the Euler product (p. 1; OAI26BSD lines 17–49), Theorems 1.2, 1.3, the sentence before them and Section 1.1 (p. 2; lines 53–72), [36, Corollary 1.4] (p. 4; line 178), *Organization of the proof* (p. 11; line 530), Theorems 12.1, 13.6, 14.3, 15.1 (pp. 756, 796, 828, 873), Corollaries 16.1, 16.3, 16.5, 16.7, 16.9 (pp. 889–892); OAI26RHE Theorem 1.1 (p. 1; line 27), Corollary 1.4 (p. 3; line 116); OAI26lib and OAI26CC: `MainStatement`, `Lower`, `HW.RankBound`, `HW.EllipticRH`, `HW.Radial`, `Arithmetic`, `Effective`, `HasOrder`, `LowerShort`, `HasMeromorphicContinuation`, `WeakBSD` opened and compared with the README statements; ten further names (`IsLFunction`, `Upper`, `of_bounds`, `Modularity`, `IsCompletion`, `reduce_short`, `arithmetic_of_window`, `upper_of_arithmetic`, `StrongAt`, `fricke`) found in the cached library files.
- Library declarations opened at the pins: Tau Ceti `LSeries.IsContinuationOn` (`NumberTheory/LSeries/Continuation.lean`), `LSeries.HasEntireExtension` (`EntireExtension.lean`; it includes `abscissaOfAbsConv a < ⊤`), `WeierstrassCurve.WeakBirchSwinnertonDyer` (`BirchSwinnertonDyer/Statement.lean`), `TauCeti.ZeroFreeRightOf` (`Analysis/Meromorphic/ZeroFree.lean`), `TauCeti.frickeGL` (`Fricke/Matrix.lean`), `WeierstrassCurve.shortCurve` (`ShortWeierstrass.lean`).
- Cross-roadmap citations resolved: 15 rows above, on main; the three of 4.1 also at the head of #3027.
- Dependency check: `depcheck: 60 roadmaps, 216 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7aa8c96fd2d4`. No file changes outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean`, 7 `sorry` warnings and nothing else; the elaborated types of the 23 declarations agree with the README statements, no binder lost.
- Padding probe: on a scratch copy, `rfl`, `simp` with every definition of the file unfolded, `simp_all`, `infer_instance` and `assumption` close none of the 7 theorems.
- Ownership: no Euler product over `Nat.Primes`, no prime count with one constant, no rank statement of these forms in the pinned libraries or in another roadmap; ZerosOfEllipticLFunctions (#7622) names 2.1, 2.2, 5.2 and Layers 3–4 as stated here.

Downstream use: 6.3 (b) (README 6.3 and the summary), 10 clauses: E elliptic over ℚ → Mathlib `WeierstrassCurve`, `IsElliptic`; L-function, exactly one → 2.2 ← EllipticCurveModularity Layer R29.6; ord(L, 1) ∈ ℕ → 2.2; rk(E) → Mathlib `Module.rank`; RB, ZF, Rad → 5.1; `P(1/2)` → 4.1 (c) ← RiemannHypothesisStatementsAndConsequences §9.9, GeneralizedRiemannHypothesisFromWindowBounds §5.2; coefficient-form modularity → 3.2 ← EllipticCurveModularity Layers R29.3, R29.4, R29.6; short models and transfer of points → 6.2 ← Tau Ceti `shortCurve`, `smul_shortCurve`, `Affine.Point.addEquivVariableChange`; Lower → 6.2, Mathlib `Module.le_rank_iff`; HM and the weak predicate → 2.4 ← Tau Ceti `WeakBirchSwinnertonDyer`, `fg_point_of_numberField`. The scratch statement (the Lean form of (c) without `hP`) elaborates with no further instance or hypothesis.

Downstream use: 2.4 (b)–(d) (summary and *Downstream consumers*), 6 clauses: HM → 2.3; weak predicate → Tau Ceti `WeakBirchSwinnertonDyer`; RI → 2.3; passage between readings → 1.2; existence of the L-function → 2.2 ← EllipticCurveModularity Layer R29.6; rk = frk → Tau Ceti `fg_point_of_numberField`, Mathlib `Module.finrank_eq_rank`.

Overlap check: read ZerosOfEllipticLFunctions (#7622), EllipticCurveModularity (main), CMRankZeroConverse (main), RiemannHypothesisStatementsAndConsequences and GeneralizedRiemannHypothesisFromWindowBounds (main, #3027). Completions of `L(E, s)` and the zero-free equivalence: owner here (5.2); ZerosOfEllipticLFunctions states its own variant for every level and sign and names 2.1, 2.2, 5.2 with the difference. Entire continuation: EllipticCurveModularity Layer R29.6, cited. Prime counts for large `y`: RiemannHypothesisStatementsAndConsequences §9.9, cited. CMRankZeroConverse: nothing shared.

Source independence: 14 passages compared with 4 sources (OAI26BSD, OAI26RHE, OAI26lib, OAI26CC), none shared beyond statement shapes the mathematics forces; largest share OAI26lib, 18 of 35 citations in the body; contents compared with OAI26BSD's sixteen sections and OAI26lib's folders `BSD`, `EllipticRank`, `RankCircuits`: independent (Layers 1–2 have no counterpart; the order of Layers 3–6 is forced by the *Needs:* lines 5.3 → 4.1, 5.4 → 3.1, 4.1, 5.3 and 6.x → 5.x).

Research link: Layers 5–6 restate the rank-equality claims of OpenAI's December 2026 manuscripts (OAI26BSD Theorems 1.1–1.3; OAI26RHE Theorem 1.1, Corollary 1.4) and their formal library; Layer 3 is the modularity theorem (Wiles 1995; Breuil–Conrad–Diamond–Taylor 2001, as OAI26BSD p. 1 cites); Layers 1–2 tie them to Tau Ceti's weak Birch–Swinnerton-Dyer predicate. Rests on the README and OAI26BSD §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published, personal and fit tests: the joint and rank statements come from OAI26BSD, OAI26RHE and the openai/math library at 25d68c0, built on arithmetic tensor geometry (OAI26BSD p. 11). Field: number theory. CBirkbeck matches no author (OpenAI). Modularity: Wiles, Annals 141 (1995); BCDT, JAMS 14 (2001).

## Not verifiable

- Wiles 1995 and Breuil–Conrad–Diamond–Taylor 2001 were not opened: their venues come from OAI26BSD's bibliography ([59], [6]); the README gives them no locator, and they serve only the `Scope:` line.

## Source issues

- none

## For the human reviewers

- Licence: `MeromorphicRankStatement`, `InternalRankStatement`, `RankBound` and `RadialBound` in `Suggested.lean` state what openai/math (25d68c0) states as `WeakBSD` (`ComparatorChallenges/BSD.lean`), `BSD.MainStatement`, `HW.RankBound` and `HW.Radial`, under other names.
- 4.1 (c) and 6.3 (b) hold with no prime-count hypothesis only through `RiemannHypothesis` as a theorem of GeneralizedRiemannHypothesisFromWindowBounds §5.2, whose source is an unrefereed formal proof; the Lean headline 6.3 (c) keeps `P(1/2)` as a hypothesis.
