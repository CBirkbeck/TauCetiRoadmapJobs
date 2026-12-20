<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40361#issuecomment-7890855529 -->
Review (claude) of 1d9828a

Verdict: accepted

**Source independence:** 11 passages compared with 4 sources, none shared beyond what the mathematics forces (the four branches of the local polynomial, the phrase for the rank equality, the clauses of the formal definitions); largest share OAI26lib, 34 of 50 locators (each file or numbered result on a source line of the layers counted once per line); contents compared with OAI26lib (its folders `BSD`, `EllipticRank`, `RankCircuits`) and with the introduction and Chapters 12–16 of OAI26BSD: independent.

**Research link:** the headline is the rank part of the Birch–Swinnerton-Dyer conjecture in the forms of OpenAI's 2026 manuscripts and Lean library (OAI26BSD Theorems 1.1–1.3, OAI26lib `MainStatement`), tied to the theorem of Gross, Zagier and Kolyvagin in analytic rank at most one; rests on the sources read and the README's Checks.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26BSD, OAI26RHE, OAI26lib and OAI26CC, all in github.com/openai/math and none refereed. Field: number theory. No author of a source matches the pull request's author. The lowest rung uses declarations at the pins.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The one finding of the first round (the Check of 2.3 on an infinite rank) and its four small corrections and two format notes are all repaired, and the repaired passages, the fifteen sampled targets and the headline theorems held under recomputation against the sources, the supplier sections on main and the pinned libraries. There is one small correction (a clause missing from one sentence of the Summary) and no format note; nothing blocks.

## C01 — The Summary says that with an entire extension "the three readings coincide", but 1.2 (b) proves this only for a half-plane inside the region of absolute convergence

A reader of the Summary alone takes the convex reading to determine the order for every right half-plane; it does not. The sentence is in the first headline bullet (lines 19–20); the statement it summarises, 1.2 (b) (lines 164–165), carries the hypothesis `τ ≥ σ_a(a)`, and the route of 1.2 (a) (lines 177–179) itself shows why it is needed. Instance: the coefficients of 11a1 have an entire extension and `σ_a ≥ 1` (the series `Σ abs(a_n)/n` diverges, Check of 2.1). Take `τ = 0`. Any `F` analytic on a convex open `U ⊇ {Re s > 0}` and equal to `LSeries a` on `Re s > 0` vanishes on the strip `0 < Re s < 1`, where Mathlib's sum is the junk value `0`, hence on `U`, contradicting `LSeries a 2 ≠ 0`. So no admissible pair exists and (V_0) holds for `n = 7` as well as for `n = 0`, while (M) and (C) hold for `n = 0` only.

The smallest change: "When the series has an entire extension, the three readings coincide, the convex one taken with a half-plane on which the series converges absolutely." Tested on the instance: at `τ = 3/2 ≥ σ_a` the pair `(ℂ, L)` is admissible and (V_τ) holds for `n = 0` only.

## Repairs of the first round, item by item

| item | repaired passage (as it now reads) | state |
|---|---|---|
| F01 (2.3, first Check) | "`RI(E)` and `Upper(E)` exclude an infinite rank, since they bound the cardinal itself above by a natural number. `Lower(E)` does not: with `rk(E) = ℵ₀` every `m ≤ rk(E)` holds, so `Lower(E)` is true whatever the L-function, while `Upper(E)` and `RI(E)` are false." | repaired |
| C01 (Summary) | "Its two joint statements are those of the manuscript's formal library, each stated here under further hypotheses (the count of primes, and for the second also modularity and the conclusion of the first), so each follows from the library's unconditional form" | repaired; the same wording now in 1.2 (source note), the opening of Layer 3, 4.1 and 5.4 |
| C02 (2.4 (a)) | "every `W : WeierstrassCurve K` with `[W.IsElliptic]` (the base of EllipticCurvePeriodsAndModularParametrizations Layer 3) … for a singular `W` its conclusion is the clause (V_τ) of 1.2 at `τ = 3/2`, `z₀ = 1`, `n = frk(W)`" | repaired |
| C03 (6.2 locator) | "(OAI26BSD p. 2, before Theorem 1.2; its paragraph *Organization of the proof*, p. 11, assigns them to Parts I and II)" | repaired (OAI26BSD line 53 on p. 2; line 530 on p. 11) |
| C04 (Scope) | "is outside this roadmap and is stated in no roadmap" | repaired |
| N01 (Layer 2 Dependencies) | "…, EllipticCurves Layer 6, EllipticCurves §7.3 and EllipticCurveModularity Layer R29.6." | repaired |
| N02 (5.3 needs) | "*Needs:* §§2.2, 4.1, 5.1 and 5.2." and Layer 5 Dependencies likewise | repaired; 5.2 does not need 5.3 |

`design/plan.json` carries the same repairs (test "infinite rank" of 2.3, hypotheses of 2.4, prerequisite 5.2 of 5.3). The pattern of F01 (a statement credited with a guard it does not give) was looked for in the rest: 5.1 (a) credits the upper direction, 6.1 and 6.2 take finiteness of the order from 2.2, and no other passage credits `Lower`.

## Verified sound

**Principles.** No route-specific shortcut (1.2 for every sequence, point and `n`; `HM_K(W)` over every number field; `P(σ)` for every `σ ∈ [1/2, 1)`), no re-planned roadmap, single direction of supply, no copied passage, no algorithm (the manuscript's Corollary 16.9 is named as one and excluded). A design has no `Suggested.lean`: no sorry'd data, no `set_option`. Elaboration: not available (this lane does not elaborate).

**Dependency check.** Output:

    candidate: RankAndOrderOfVanishingForRationalEllipticCurves is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 177 edges, 0 problem(s)

No UPWARD or CYCLE line.

**Section check.** Output:

    sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All 16 sections have a needs line; each was read against its statement and route.

**Sources (the 15 sampled targets; no locator was flagged as unverified).** Read by me at the locators:

- OAI26CC `BSD.lean`: `HasseWeil.HasMeromorphicContinuation` (meromorphic, equal to `E.LSeries` on `Re s > 3/2`; line 35), `WeierstrassCurve.Affine.NumberField.WeakBSD` (order equal to `Module.finrank ℤ E.Point`; line 50), `Rat.weakBSD` (line 60); `BSD.json` names the solution module and theorem (lines 7–8). These are 1.1's notion and `HM_K(W)` of 2.3, clause for clause.
- OAI26lib: `BSD/Statement.lean` `MainStatement`, `Lower` (= `RI`, `Lower` of 2.3); `EllipticRank/Statement.lean` `pointRank`, `localFactor`, `IsLFunction`, `Upper` (2.1–2.3); `BSD/Assembly.lean` `of_bounds` (2.3, 6.3 (a)); `BSD/WeakBSD.lean` `Rat.weakBSD`, proved from `RADCOM.main` through `AnalyticAt.meromorphicOrderAt_eq` and `Module.finrank_eq_of_rank_eq` (the passage 1.2 and 2.4 describe); `RankCircuits/Arithmetic.lean` `HW.Euler`, `HW.IsCompletion`, `HW.RankBound`, `HW.EllipticRH`, `HW.Radial`, `Arithmetic` (5.1–5.3; `Arithmetic` is unconditional, with `EllipticRH` on completions, as the repaired Summary says); `RankCircuits/Analytic/HW/Radial.lean` `IsLFunction.unique`, `Radial.rankBound`, `IsCompletion.zero_iff` (on `0 < Re s`), `Radial.ellipticRH`; `RankCircuits/Analytic/HW.lean` `arithmetic_of_window` (from `PNT.Effective` and two further inputs); `RankCircuits/Analytic/PNT.lean` `W`, `Effective` (`abs(W x − exp x) ≤ C·exp(x/2)·(1 + x)²` for `x ≥ 0`: the logarithmic form of `P(1/2)`); `RankCircuits/XL/Modularity.lean` `Modularity`; `XL/Classic/Atlas.lean` `Atlas` (`trace q ^ 2 ≤ 4q`, `abs(trace q) ≤ 1` at bad `q`, `det`, `poly`, `pp`, `coeff`); `XL/Classic/Stages.lean` `Score`, `Atlas.StrongAt` (`0 < N`; good exactly when `v_q(N) = 0`; at bad `q`, trace nonzero exactly when `v_q(N) = 1`; a cusp form on `Gamma0 N` of weight 2 with `fricke N f = ±f`); `Transcendence/MixedTate/Modular/Newform.lean` `W N = !![0, −1; N, 0]`, `fricke` (the slash with determinant); `BSD/RADCOM/HasOrder.lean` `HasOrder`, `LowerShort` (unconditional; 5.4's conclusion); `BSD/RADCOM/EC/Defs.lean` `Curve`; `BSD/RADCOM/ShortBridge.lean` `reduce_short`, `independent_of_short`, `lower_of_short`; `BSD/RADCOM.lean` `main`, `independent`; `BSD/RADCOM/Join/Part24.lean` `Join.LowerShort`, `Join.Lower`, `Join.MainStatement`; `EllipticRank/UpperOfArithmetic.lean` `upper_of_arithmetic`; `EllipticRank.lean` `upper`; `EllipticRank/Main.lean` `arithmetic`; `RankCircuits/LT/Coda.lean` `modularity`. Each is in the file the README names.
- OAI26BSD: Theorem 1.1 and the Euler product with its four kinds of factor (p. 1); the sentence on independence, Theorems 1.2 and 1.3, Section 1.1 with convergence on `Re s > 3/2` (p. 2); the use of [36, Corollary 1.4] (p. 4, line 178); *Organization of the proof* (p. 11); Theorems 12.1 (p. 756), 13.6 (p. 796), 14.3 (p. 828), 15.1 (p. 873, concluding `a` points independent modulo torsion); Corollaries 16.1 and 16.3 (p. 889), 16.5 (p. 890), 16.7 (p. 891), 16.9 (p. 892, an algorithm). All at the printed pages given.
- OAI26RHE: Theorem 1.1 (p. 1: every zero of `Λ(E, s)` has real part 1, with `Λ = (√N/2π)^s Γ(s) L`), Corollary 1.4 (p. 3).

**Library declarations opened at the pins (file given; all present under the names the README uses).** Mathlib: `meromorphicOrderAt_congr`, `AnalyticAt.meromorphicOrderAt_eq`, `isClopen_setOfPred_meromorphicOrderAt_eq_top` (`Analysis/Meromorphic/Order.lean`); `toMeromorphicNFOn`, `MeromorphicNFAt.meromorphicOrderAt_nonneg_iff_analyticAt` (`NormalForm.lean`); `LSeries_analyticOnNhd` (`NumberTheory/LSeries/Deriv.lean`), `LSeriesSummable_iff_of_re_eq_re` (`Basic.lean`), `LSeries_eventually_eq_zero_iff'` (`Injectivity.lean`); `Set.Countable.isPathConnected_compl_of_one_lt_rank`; `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`; `Convex.isPreconnected`; `HasProd.unique`; `WeierstrassCurve.localPolynomial` (branches `1 − aX + qX²`, `1 − X`, `1 + X`, `1`), `localPowerSeries`, `LFunction` (an Euler product over `HeightOneSpectrum (𝓞 K)`, `K` any number field, no `IsElliptic`), `LSeries` (`AlgebraicGeometry/EllipticCurve/LFunction.lean`); `EulerProduct.eulerProduct_hasProd`; `Rat.HeightOneSpectrum.primesEquiv`; `PadicInt.residueField`; `WeierstrassCurve.hasGoodReduction_iff_isElliptic_reduction`; `WeierstrassCurve.exists_variableChange_isShortNF`; `ModularForm.hasSum_qExpansion`; `Complex.Gamma_zero`, `Complex.Gamma_neg_nat_eq_zero`, `Complex.differentiable_one_div_Gamma`; `Chebyshev.theta`, `Chebyshev.theta_le_log4_mul_x`; `RiemannHypothesis`; `Module.le_rank_iff`, `Module.finrank_eq_rank`. Tau Ceti: `TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane` (two `Meromorphic` functions equal on `{σ < Re s}` agree on every punctured neighbourhood), `TauCeti.meromorphicContinuation` (`Analysis/Meromorphic/Continuation.lean`); `TauCeti.ZeroFreeRightOf`; `LSeries.IsContinuationOn` (open, preconnected, analytic, meets `σ_a < Re s`, equal to the series there: reading (C)), `LSeries.IsContinuationOn.eqOn_of_subset`, `LSeries.HasEntireExtension` (it includes `σ_a < ⊤`), `…exists_isContinuationOn_univ`, `…of_extension_of_eq_on_lt_re`; `WeierstrassCurve.WeakBirchSwinnertonDyer` (an existence field and a universal field with `Module.finrank`, on the sequence `(↑) ∘ E.LFunction`: reading (C) at `z₀ = 1`, `n = frk(E)`); `WeierstrassCurve.isMultiplicative_LFunction`; `WeierstrassCurve.hasse_bound`; `WeierstrassCurve.Affine.fg_point_of_numberField`; `WeierstrassCurve.Affine.Point.addEquivVariableChange` (`(C • W).toAffine.Point ≃+ W.toAffine.Point`); `HeckeRing.GL2.Newform.toCuspFormGamma0`, `coe_toCuspFormGamma0`, `qExpansion_coeff_prime_ne_zero_iff` (`a_p ≠ 0 ↔ v_p(N) = max 1 (v_p(cond χ))`), `normalizedFrickeOperatorCusp_eq_frickeSign_smul`, `frickeSign_eq_one_or_neg_one`; `TauCeti.coe_normalizedFrickeOperatorCusp` (normalizer times the slash by `frickeGL ℝ N`), `TauCeti.atkinLehnerNormalizer_weight_two` (the normalizer is `1` in weight 2).

**Supplier citations** (every section, the changed ones included; all suppliers are on main and none is on the list of roadmaps never to cite; RiemannHypothesisStatementsAndConsequences and GeneralizedRiemannHypothesisFromWindowBounds are sub-roadmaps of RiemannHypothesisForDirichletLFunctions on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4 | yes | yes | *The bad factors and all Dirichlet coefficients*: `P_ℓ = 1 − A_ℓT + (ℓT² or 0)`, the transport from the completion at `v` to `ℚ_ℓ` through `primesEquiv`, the prime-power recurrences |
| 2.1 | EllipticCurveModularity Layer R29.6 | yes | yes | *Elliptic coefficient summability* |
| 2.1, 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | product over the primes of `𝓞_K`; `LSeries ≠ 0` on `Re s > 3/2`, `> 0` for real `s` |
| 2.2, 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes | `IsContinuation` (open, convex, contains `{Re s > 3/2}` and `1`); the entire continuation over `ℚ` |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | `analyticRank = (analyticOrderAt F 1).toNat`, with the order finite; 11a1 order 0 with value 0.2538419, 37a1 order 1 |
| 2.4 (changed), 6.3 | EllipticCurvePeriodsAndModularParametrizations Layer 3 (base) and §3.7 | yes | yes | base "`W : WeierstrassCurve K` with `[W.IsElliptic]`"; weak assertion: every such continuation has analytic rank equal to the Mordell–Weil rank |
| 2.3, 6.3 (Checks) | EllipticCurvePeriodsAndModularParametrizations, worked example `389.a1` and `5077.a1` | yes | yes | the two equations, ranks 2 and 3 |
| 2.2, 2.4 (changed line), 5.2 | EllipticCurveModularity Layer R29.6, *Continuation and the functional equation* | yes | yes | entire `Λ = N^(s/2)(2π)^(−s)Γ(s)L`, `Λ(s) = wΛ(2 − s)`, `w ∈ {1, −1}`, level the conductor; 11a1 Fricke eigenvalue `−1`, sign `+1` |
| 3.2 | EllipticCurveModularity Layer R29.6, *The three equivalent modularity formulations* | yes | yes | newform of weight two, level `N_E`, trivial character, `A_n(F) = a_n(E)` |
| 3.2 | EllipticCurveModularity Layers R29.3 and R29.4 | yes | yes | attached newform; integer coefficients; local polynomials |
| 3.2 | EllipticCurves Layer 3 | yes | yes | the Hasse bound |
| 2.4 | EllipticCurves Layer 6 and EllipticCurves §7.3 | yes | yes | Mordell–Weil; the statement of BSD over `ℚ` |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | `ZeroFreeRightOf` |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes | yes | at `ℚ`: `Chebyshev.theta x − x = O(x^σ log² x)` with an absolute constant, `σ ∈ [1/2, 1)`; `O(√x log² x)` under `RiemannHypothesis` |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | states `RiemannHypothesis` as a theorem of its formal source |
| 2.4, 5.3, 5.4 (Checks) | ArithmeticStatisticsPartVI, *Heegner logarithm and low rank* | yes | yes | the low-analytic-rank implication over `ℚ`; used in Checks only |

**Adversarial pass** (changed passages, sampled targets, headlines, the small correction; values recomputed here).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.3 Check (repaired) | `rk = ℵ₀` | `Lower`: every `m ≤ ℵ₀` true; `Upper`: `ℵ₀ ≤ r` false and an L-function exists (2.2), so false; `RI`: `ℵ₀ = r` false | holds | none |
| 2.3 `Upper ∧ Lower ⇒ RI` | `m = r = ord(L, 1)` | `rk ≤ r` and `r ≤ rk` | holds | none |
| 2.4 (a) (repaired) | elliptic `W`; order `⊤` | (M) at `n = frk` gives `ord(F, 1) = frk` for every §3.3 pair (`τ = 3/2`), so `toNat = frk`; `toNat ⊤ = 0` cannot occur since (V_τ) gives a finite order | holds | none |
| 2.4 (c), (d) | §3.7 for `E/ℚ`; `HM ⇒ RI` | `(ℂ, L)` is a §3.3 pair, `ord(L, 1)` finite (2.2), so `toNat` equality is equality; `3/2 ≥ σ_a` by summability; `rk = frk` from finite generation | holds | none |
| 1.1 | `a(n) = n!`; `a = δ₀`; `a ≡ 1` | `σ_a = +∞`, series `0`, order `∞`; term at `n = 0` is `0`, order `∞`; `ζ`: orders `−1, 0, 1` at `1, 0, −2` | holds | none |
| 1.2 (a) | `τ < σ_a`; `a ≡ 1`, `z₀ = 0` | junk `0` on the strip forces `F ≡ 0`, against `a(n) ≠ 0`: no pair; every convex set with `0` and a half-plane contains `1`: no pair, (V_τ) true for `n = 0` and `n = 5` | holds | none |
| 1.2 (b), first clause | `a = 0` on `n ≥ 1`; prime indicator at `z₀ = 2` | `F ≡ 0`, order `∞ ≠ n`: (C) false; (C) true with `n = 0` (`P(2) > 0`), (M) false (growth `log 1/(s − 1)`) | holds | none |
| 1.2 (b), equivalence; Summary bullet 1 | 11a1, `τ = 0` and `τ = 3/2` | `τ = 0`: no pair, (V_0) true for `n = 7`; `τ = 3/2`: `(ℂ, L)` admissible, `n = 0` only | 1.2 (b) holds; the Summary sentence lacks `τ ≥ σ_a` | C01 |
| Conventions, 2.1 | 11a1 at `2`, `11`; `(5, 5)` | 4 affine points mod 2 and one at infinity, `a₂ = −2`; `1 + 2/4 + 2/16 = 13/8`, factor `8/13`; `121/120`; inverse of `1 + 2T + 2T²`: `1, −2, 2, 0, −4`; `25 + 5 = 30 = 125 − 25 − 50 − 20`; `a_p ≡ p + 1 ≡ 2 (mod 5)` for `p ≡ 1 (mod 5)` | holds | none |
| 2.2 | `E.LSeries` of 11a1; the cut-off function | junk `0` on `Re s < 1`, nonzero at `2`: not entire; cut-off has the Euler product, is not entire | holds | none |
| 3.1 | 11a1; 32a2 at `2`; 37a1 at `37`; slash without determinant | `c(4) = 4 − 2 = 2`, `c(121) = 1`; `t₂ = 0`, `v₂(32) = 5`; `t₃₇ = −1`, `v₃₇ = 1`; `det = N`: `N·(Nz)^(−2) = N^(−1)z^(−2)`; `W_N² = −N·I` acts by `N²·(−N)^(−2) = 1`; variant gives `f = N²f` | holds | none |
| 3.2 | `q ∣ M`, trivial character | `v_q(M) = max(1, 0) = 1`; weight-two normalizer `1` | holds | none |
| 4.1 | `y = 1`, `y = 2`, `σ = 1` | `abs(0 − 1) = 1 ≤ C`; `2 − log 2 ≈ 1.307`, `√2·(1.693)² ≈ 4.054`; `abs(θ − y) ≤ max(θ, y) ≤ (log 4)·y` | holds | none |
| 5.1 (a), (b) | 37a1 with `−L′/L`; simple pole; `rk` infinite | limit `−1`, clause `r = 1`, `c = 1/2` fails; limit `−1`, clause `r = 0`, `c = −1/2` fails; `r = r₀ + 1` contradicts the limit `r₀` | holds | none |
| 5.2 | `s = −k`; 11a1 | `Λ(−k) = wΛ(2 + k) ≠ 0`, `1/Γ(−k) = 0`; `√11/(2π) ≈ 0.5279`, `× 0.2538 ≈ 0.1340` | holds | none |
| 5.3 and Summary (repaired) | library `Arithmetic` against 5.3 | `RankBound = RB`, `Radial = Rad`, `ZF` from `Rad` by 5.1 (a): the library form implies 5.3 | holds | none |
| 5.4 (repaired attribution) | 37a1, `a = 1` | `(8y + 4)² = (4x)³ − 16(4x) + 16`; `4(−16)³ + 27·16² = −16384 + 6912 = −9472`; `(0, 0) ↦ (0, 4)`; Theorem 1.3 at `m = a` gives the points on `E`, the variable change carries them | holds | none |
| 6.1, 6.2, 6.3 | `m = 0`; `y² = x³ + x/16 + 1/64`, `D = 2` | empty family; `u = 1/2`: `16·(1/16) = 1`, `64·(1/64) = 1`; `u = 2`: `1/256`; discriminant scales by `u^(−12) ≠ 0` | holds | none |
| Summary, bullets 2–4 | against 3.1–3.2, 4.1 (a), 6.3 (b) | same hypotheses; in bullet 4 the second hypothesis is the conclusion of 5.4, which implies the short-model joint statement, so the bullet follows from 6.3 (b) | holds | none |

**Duplication audit.** By object, in the pinned libraries, the roadmaps on main and the open heads: no comparison of a meromorphic order of an L-series with `LSeries.IsContinuationOn`; no Euler product of `E/ℚ` over `Nat.Primes` with the `ℚ_p` polynomials (EllipticCurvePeriodsAndModularParametrizations §3.2 is over the primes of `𝓞_K`; EllipticCurveModularity Layer R29.4 has the local identity and the recurrences, which 2.1 cites); no cusp form on `Γ₀(N)` with the coefficients of `E` stated without a newform; no bound for `θ` with one constant on `[1, ∞)` under a zero-free half-plane (§9.9 is an `O`-bound; ExplicitPrimeCounting states explicit bounds from thresholds on). Sections 2.1 and 4.1 are sections of this roadmap, each with the sentence saying where it belongs; the README has no gap token and no "must provide" line. No id cited here is dropped by an open pull request, and no open pull request changes this roadmap.

Overlap check: read EllipticCurveModularity, RiemannHypothesisStatementsAndConsequences, CMRankZeroConverse (and, by search, EffectiveClassNumbers and SelbergClassZeros); nothing shared.

**Completeness.** Six layers, each with Examples and Dependencies; the order is forced by the needs lines (2 needs 1; 3 needs 2.1; 5 needs 2.2, 3.1 and 4.1; 6 needs 2–5), and no layer is named after a source's chapter.

**Headline theorems.** The bridge (1.2, 2.4), modularity in coefficient form (3.2), the prime count (4.1 (a)), the rank equality from the joint statements (6.3). Every carrier they name is at the pins, so each is statable at the package stage.

Downstream use: `HM_ℚ(E)` implies `WeierstrassCurve.WeakBirchSwinnertonDyer E`, 4 clauses: `E` elliptic over `ℚ` → Mathlib; `HM_ℚ(E)` → 2.3 on `Meromorphic`, `meromorphicOrderAt`, `Module.finrank`; the existence field → 1.2 (a), the pair of the normal form and the complement of the poles; the universal field → 1.2 (a) at `z₀ = 1`, `n = frk(E)`, on the sequence `(↑) ∘ E.LFunction`.

Downstream use: the rank equality from the two joint statements, 7 clauses: `P(1/2)` → 4.1 on `Chebyshev.theta`; L-function of `E` → 2.2 on `HasProd`, `localPolynomial`, `Differentiable`; `RB`, `ZF`, `Rad` → 5.1 on `Module.rank`, `analyticOrderAt`, `deriv`; modular in coefficient form → 3.1 on `CuspForm`, `Gamma0`, the slash; `W_(A,B)` and "carried to" → Conventions on `WeierstrassCurve.VariableChange`; `RI`, `HM` → 2.3; the two weak predicates → Tau Ceti and EllipticCurvePeriodsAndModularParametrizations §3.7.

Source independence: 11 passages compared with 4 sources, none shared beyond what the mathematics forces (the four branches of the local polynomial, the phrase for the rank equality, the clauses of the formal definitions); largest share OAI26lib, 34 of 50 locators (each file or numbered result on a source line of the layers counted once per line); contents compared with OAI26lib (its folders `BSD`, `EllipticRank`, `RankCircuits`) and with the introduction and Chapters 12–16 of OAI26BSD: independent.

Research link: the headline is the rank part of the Birch–Swinnerton-Dyer conjecture in the forms of OpenAI's 2026 manuscripts and Lean library (OAI26BSD Theorems 1.1–1.3, OAI26lib `MainStatement`), tied to the theorem of Gross, Zagier and Kolyvagin in analytic rank at most one; rests on the sources read and the README's Checks.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26BSD, OAI26RHE, OAI26lib and OAI26CC, all in github.com/openai/math and none refereed. Field: number theory. No author of a source matches the pull request's author. The lowest rung uses declarations at the pins.

## Not verifiable

- Whether Lean accepts the formal library's proofs of `Arithmetic`, `LowerShort` and `modularity`: the files were read as text, not built; the roadmap relies on none of them.
- The manuscripts' proofs: only the statements and pages cited were read.
- The values `L(11a1, 1) ≈ 0.2538` and the analytic ranks of 389a1 and 5077a1: taken from EllipticCurvePeriodsAndModularParametrizations §3.4 and its worked examples, not recomputed.
- The independence of `(−1, 1)` and `(0, 0)` on 389a1: both points lie on the curve; independence not computed.
- Ownership against the board package TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions: it has a target text only, no design to compare.

Automatic checks set aside as false positives: nine names reported as absent from the pinned libraries (`Atlas.StrongAt`, `HW.EllipticRH`, `Join.LowerShort`, `Join.MainStatement`, `Radial.ellipticRH`, `Radial.rankBound`, `Rat.weakBSD`, `NumberField.WeakBSD`, `WeierstrassCurve.Affine.Rat.weakBSD`) are declarations of the sources OAI26lib and OAI26CC, cited as such on source lines, and each is in the file named.

## Source issues

- none

## For the human reviewers

- A board package at the target stage, TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, lists the Euler product over rational primes, the L-function of `E` and the zeros equivalence, which 2.1, 2.2 and 5.2 state here; it is not citable yet, so one owner must be chosen.
- The unconditional form 6.3 (b) rests on GeneralizedRiemannHypothesisFromWindowBounds §5.2, which states `RiemannHypothesis` as a theorem of a formal proof; 6.3 (c) is the form with `P(1/2)` as a hypothesis.
- OAI26CC `BSD.lean` carries an Apache-2.0 header of The Formal Conjectures Authors with a line saying the file was modified (OAI26CC lines 6–20); the README cites it by declaration name only.
- All four sources are unrefereed and machine-written (the manifest says so); the scope rests on maintainers' decision 1 alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1d9828a0c32cfb51e4e98922dcf217be2fac4cfb", "job": "REV-DESIGN-RankAndOrderOfVanishingForRationalEllipticCurves~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
