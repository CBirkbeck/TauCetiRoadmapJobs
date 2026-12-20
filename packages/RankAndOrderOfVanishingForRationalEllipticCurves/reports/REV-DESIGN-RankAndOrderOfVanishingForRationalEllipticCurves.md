<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40361#issuecomment-7890171813 -->
Review (claude) of ed4b71f

Verdict: needs_changes

**Source independence:** 10 passages compared with 4 sources, none shared beyond what the mathematics forces (the four branches of the local polynomial, the phrase for the rank equality); largest share OAI26lib, 19 of 39 locators; contents compared with OAI26lib (its folders `BSD`, `EllipticRank`, `RankCircuits`) and with the part and chapter headings of OAI26BSD read at Chapters 12–16: independent.

**Research link:** the headline is the rank part of the Birch–Swinnerton-Dyer conjecture in the forms of OpenAI's 2026 manuscripts and Lean library (OAI26BSD Theorems 1.1–1.3, OAI26lib `MainStatement`), tied to the theorem of Gross, Zagier and Kolyvagin in analytic rank at most one; rests on the sources read and the README's Checks.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26BSD, OAI26RHE, OAI26lib and OAI26CC, all in github.com/openai/math and none refereed. Field: number theory. No author of a source matches the pull request's author. The lowest rung uses declarations at the pins.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of 2.3 says that `Lower(E)` excludes an infinite rank; it does not, and `Upper(E)` is the statement that does

   A reader who uses this Check to decide which of the four statements of 2.3 guards against the junk value `frk(E) = 0` of an infinite rank is told the wrong one. The first Check of 2.3 (line 334) reads: "`RI(E)` and `Lower(E)` exclude an infinite rank, since they compare the cardinal itself with a natural number." `Lower(E)` is: for every L-function `L` of `E` and every `m ∈ ℕ` with `m ≤ ord(L, 1)`, `m ≤ rk(E)`. If `rk(E)` were `ℵ₀`, every instance `m ≤ ℵ₀` holds, so `Lower(E)` is true for every `L`: it compares the cardinal with a natural number from below and excludes nothing. The statements that exclude an infinite rank are `RI(E)` (`rk(E) = r` with `r ∈ ℕ`) and `Upper(E)` (`rk(E) ≤ r`), as the README itself says of the upper direction in the route of 5.1 (a) ("which excludes an infinite rank and gives `rk(E) ≤ r₀`").

   The smallest change: write "`RI(E)` and `Upper(E)` exclude an infinite rank" in that Check; one may add that `Lower(E)` holds for an infinite rank whatever `L` is. Tested on the instance above: with `rk = ℵ₀`, `Upper` fails (`ℵ₀ ≤ r` is false), `RI` fails, `Lower` holds.

**Summary.** The design needs one change: a Check of 2.3 says that the lower statement excludes an infinite rank, which is false (the upper statement does). Everything else I recomputed held: the three readings of the order and their comparison, the Euler product and the worked values for 11a1, 37a1 and 389a1, the coefficient form of modularity against the pinned newform and Fricke declarations, the prime count, the radial bound, the two joint statements against the formal library, and the final deduction. There are four small corrections and two format notes, none blocking.

## C01 — The Summary says the two joint statements are "taken exactly from the manuscript"; their form is the formal library's, weakened by hypotheses this roadmap adds

Lines 35–36 say the joint statements "are taken exactly from the manuscript". What I read: the manuscript OAI26BSD states Theorems 1.2 and 1.3 (p. 2) in terms of Taylor coefficients and independent points; the three-clause arithmetic statement with its radial clause is the library's `Arithmetic` (OAI26lib, `RankCircuits/Arithmetic.lean`), which is unconditional there and is reached from `PNT.Effective` and two further inputs in `arithmetic_of_window`; the short-model statement is the library's `LowerShort` (`BSD/RADCOM/HasOrder.lean`), also unconditional there. The README's 5.3 puts `P(1/2)` in front of the first and replaces the library's clause on zeros of a completion by `ZF(E)`; 5.4 puts modularity in coefficient form, the arithmetic conclusion and `P(1/2)` in front of the second. Both changes weaken a hypothesis of 6.3, so no result is affected, and 5.3 describes the sources accurately. The Summary sentence (and "the manuscript's form" in 4.1 and the opening of Layer 3, where the object is in the library only) would be exact as: "Its two joint statements are those of the manuscript's formal library, each stated under the hypotheses named in 5.3 and 5.4."

## C02 — 2.4 (a) is stated for every `W : WeierstrassCurve K`, but the weak assertion it concludes is defined only for elliptic `W`

EllipticCurvePeriodsAndModularParametrizations Layer 3 opens with the base "`K` a number field, `W : WeierstrassCurve K` with `[W.IsElliptic]`", and §3.7 is stated on that base. The implication of 1.2 (a) needs no ellipticity, but its conclusion in 2.4 (a) has no meaning for a singular `W` as the supplier stands. Add "elliptic" to 2.4 (a) (line 349), or say that for singular `W` the conclusion is read as the clause (V_τ) of 1.2 at `τ = 3/2`, `z₀ = 1`.

## C03 — The sentence that the two inequalities are proved independently is on p. 2 of the manuscript, not in the paragraph cited on p. 11

6.2 (lines 707–709) cites the paragraph *Organization of the proof* (OAI26BSD p. 11) for "the two inequalities are proved independently". That paragraph says which Part proves which theorem (OAI26BSD line 530); the sentence about independence stands before Theorem 1.2 on p. 2 (OAI26BSD line 53). Cite p. 2, or both.

## C04 — The Scope section hands the zeros of `L(E, s)` through sums of Frobenius traces to "another roadmap" that is neither on main nor in an open pull request

Line 812–813: "is the subject of another roadmap". No roadmap on main or in an open roadmap pull request treats it (searched by name and by "tent sum"); the only text I found is a board package at the target stage. Say that it is outside this roadmap and stated in no roadmap, as the same paragraph already does for the proofs of the joint statements.

## N01 — The Dependencies paragraph of Layer 2 omits EllipticCurveModularity Layer R29.6 for 2.4, which the needs line of 2.4 lists (lines 380 and 392–393).

## N02 — The text of 5.3 uses 5.2 ("By 5.2 its zero-free clause is the Riemann hypothesis for `L(E, s)`") while its needs line lists §§2.2, 4.1 and 5.1 only; mark the sentence as commentary or list 5.2.

## Verified sound

**Principles.** No route-specific shortcut (the bridge is for every coefficient sequence, `HM_K` for every number field, `P(σ)` for every `σ ∈ [1/2, 1)`); no re-planned roadmap; no upward supply; no algorithm (Corollary 16.9 is excluded by name); a design has no `Suggested.lean`, so no sorry'd data or `set_option`. Elaboration: not available (this lane does not elaborate).

**Dependency check.** Output: `candidate: RankAndOrderOfVanishingForRationalEllipticCurves is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)`; `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check.** Output: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. All 16 sections carry a needs line; I read each against its statement and route.

**Sources (all 15 sampled targets; no locator was flagged as unverified).** Every OAI26lib and OAI26CC declaration named on a source line was opened and is in the file named: `HasMeromorphicContinuation`, `NumberField.WeakBSD`, `Rat.weakBSD` (OAI26CC `BSD.lean` lines 35, 50, 60; `BSD.json` line 7); `MainStatement`, `Lower` (`BSD/Statement.lean`); `of_bounds` (`BSD/Assembly.lean`); `main`, `independent` (`BSD/RADCOM.lean`); `HasOrder`, `LowerShort` (`BSD/RADCOM/HasOrder.lean`); `Curve` (`BSD/RADCOM/EC/Defs.lean`); `reduce_short`, `independent_of_short`, `lower_of_short` (`BSD/RADCOM/ShortBridge.lean`); `Join.LowerShort`, `Join.Lower`, `Join.MainStatement` (`BSD/RADCOM/Join/Part24.lean`); `Rat.weakBSD` with its route through `main` (`BSD/WeakBSD.lean`); `localFactor`, `IsLFunction`, `Upper` (`EllipticRank/Statement.lean`); `upper_of_arithmetic`, `upper`, `arithmetic`; `HW.Euler`, `HW.IsCompletion`, `HW.RankBound`, `HW.EllipticRH`, `HW.Radial`, `Arithmetic` (`RankCircuits/Arithmetic.lean`); `arithmetic_of_window` (`RankCircuits/Analytic/HW.lean`); `IsLFunction.unique`, `Radial.rankBound`, `Radial.ellipticRH`, `IsCompletion.zero_iff` (`RankCircuits/Analytic/HW/Radial.lean`); `W`, `Effective` (`RankCircuits/Analytic/PNT.lean`); `Modularity`, `Atlas`, `Score`, `Atlas.StrongAt`, `fricke`, `LT.modularity`. OAI26BSD: Theorem 1.1 and the Euler product (p. 1), Theorems 1.2, 1.3 and Section 1.1 (p. 2), the use of [36, Corollary 1.4] (p. 4, line 178), *Organization of the proof* (p. 11), Theorems 12.1, 13.6, 14.3, 15.1 (pp. 756, 796, 828, 873), Corollaries 16.1, 16.3 (p. 889), 16.5 (p. 890), 16.7 (p. 891), 16.9 (p. 892): all at the pages given. OAI26RHE Theorem 1.1 (p. 1) and Corollary 1.4 (p. 3): as given. Each README definition matches its declaration clause for clause (`RI` ↔ `MainStatement`; `Upper`, `Lower`; `RB`, `Rad` ↔ `HW.RankBound`, `HW.Radial`; 3.1 (i)–(iii) ↔ `Atlas`, `Atlas.StrongAt`, `Score`; `P(1/2)` in logarithmic form ↔ `PNT.Effective`; `HM_K(W)` ↔ `NumberField.WeakBSD`), apart from the hypotheses of C01.

**Library declarations opened at the pins (48, all present).** Mathlib: `meromorphicOrderAt_congr`, `AnalyticAt.meromorphicOrderAt_eq`, `isClopen_setOfPred_meromorphicOrderAt_eq_top` (`Analysis/Meromorphic/Order.lean`); `toMeromorphicNFOn`, `MeromorphicNFAt.meromorphicOrderAt_nonneg_iff_analyticAt` (`NormalForm.lean`); `LSeries.abscissaOfAbsConv`, `LSeries_analyticOnNhd`, `LSeriesSummable_iff_of_re_eq_re`, `LSeries_eventually_eq_zero_iff'`; `Set.Countable.isPathConnected_compl_of_one_lt_rank`; `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`; `Convex.isPreconnected`; `WeierstrassCurve.localPolynomial`, `localPowerSeries`, `LFunction`, `LSeries` (`AlgebraicGeometry/EllipticCurve/LFunction.lean`; the four branches `1 − aX + qX²`, `1 − X`, `1 + X`, `1` are as the Conventions say); `ArithmeticFunction.eulerProduct`, `EulerProduct.eulerProduct_hasProd`, `Rat.HeightOneSpectrum.primesEquiv`, `PadicInt.residueField`, `HasProd.unique`; `Complex.Gamma_zero`, `Gamma_neg_nat_eq_zero`, `Gamma_ne_zero_of_re_pos`, `differentiable_one_div_Gamma`; `ModularForm.hasSum_qExpansion`; the slash of `NumberTheory/ModularForms/SlashActions.lean`, with factor `|det γ|^(k − 1)`; `Chebyshev.theta`, `Chebyshev.theta_le_log4_mul_x`, `RiemannHypothesis`; `Module.le_rank_iff`, `Module.finrank_eq_rank`; `WeierstrassCurve.hasGoodReduction_iff_isElliptic_reduction`, `exists_variableChange_isShortNF`. Tau Ceti: `TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane`, `TauCeti.meromorphicContinuation`, `TauCeti.ZeroFreeRightOf`; `LSeries.IsContinuationOn` (fields: open, preconnected, analytic, meets `σ_a < Re s`, equals the series there: the README's (C)), `IsContinuationOn.eqOn_of_subset`, `LSeries.HasEntireExtension` (it includes `σ_a < ⊤`), `HasEntireExtension.exists_isContinuationOn_univ`, `HasEntireExtension.of_extension_of_eq_on_lt_re`; `WeierstrassCurve.WeakBirchSwinnertonDyer` (an existence field and a universal field with `Module.finrank`: the README's (C) at `z₀ = 1`, `n = frk(E)`); `isMultiplicative_LFunction`, `hasse_bound`, `fg_point_of_numberField`, `Affine.Point.addEquivVariableChange`; `HeckeRing.GL2.Newform.toCuspFormGamma0`, `coe_toCuspFormGamma0`, `qExpansion_coeff_prime_ne_zero_iff` (`a_p ≠ 0 ↔ v_p(N) = max 1 (v_p(cond χ))`, which at conductor 1 is the README's clause), `normalizedFrickeOperatorCusp_eq_frickeSign_smul`, `frickeSign_eq_one_or_neg_one`, `TauCeti.coe_normalizedFrickeOperatorCusp`, `TauCeti.atkinLehnerNormalizer_weight_two`.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCurveModularity Layer R29.4, *The bad factors and all Dirichlet coefficients* | yes | yes | local polynomial identity at every prime; transport from the completion at `v` to `ℚ_p` |
| 2.1 | EllipticCurveModularity Layer R29.6, *Elliptic coefficient summability* | yes | yes | summable for `Re s > 3/2`, every number field |
| 2.1, 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes | Euler product over primes of `𝓞_K`; `LSeries ≠ 0`, `> 0` for real `s > 3/2` |
| 2.2, 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes | `IsContinuation` (open, convex, contains the half-plane and `1`); entire continuation over `ℚ` |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | `analyticRank = (analyticOrderAt F 1).toNat`; 11a1 order 0, 37a1 order 1 |
| 2.4, 6.3 | EllipticCurvePeriodsAndModularParametrizations §3.7 | yes | yes | weak assertion over a number field, for elliptic `W` (C02) |
| 2.3, 6.3 | EllipticCurvePeriodsAndModularParametrizations, worked example `389.a1` and `5077.a1` | yes | yes | ranks 2 and 3 with the equations quoted |
| 2.2, 3.2, 5.2 | EllipticCurveModularity Layer R29.6, *Continuation and the functional equation* | yes | yes | entire `Λ`, `Λ(s) = wΛ(2 − s)`, `w = ±1`, level the conductor; the 11a1 sign example |
| 3.2 | EllipticCurveModularity Layer R29.6, *The three equivalent modularity formulations* | yes | yes | newform of weight 2, trivial character, `A_n(F) = a_n(E)` |
| 3.2 | EllipticCurveModularity Layers R29.3 and R29.4 | yes | yes | attached newform; `P_ℓ(E, T) = 1 − A_ℓ T + (ℓT² or 0)` |
| 3.2 | EllipticCurves Layer 3 | yes | yes | Hasse bound |
| 2.4 | EllipticCurves Layer 6 and EllipticCurves §7.3 | yes | yes | Mordell–Weil; statement of BSD over `ℚ` |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | `ZeroFreeRightOf` |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes | yes | at `ℚ`: `θ(x) − x = O(x^σ log² x)` with an absolute constant; `O(√x log² x)` under `RiemannHypothesis` |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | `RiemannHypothesis` stated as a target |
| 2.4, 5.3, 5.4 (Checks) | ArithmeticStatisticsPartVI, *Heegner logarithm and low rank* | yes | yes | low analytic rank implication over `ℚ`, used in Checks only |

**Adversarial pass (sampled targets, headlines, the finding).**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 independence, finite order, divergence | `a(n) = n!`; `a = δ₀`; `a ≡ 1` | `σ_a = +∞`, series `≡ 0`, order `∞`; `σ_a = −∞`, term at `n = 0` is `0`, order `∞`; `ζ`: orders `−1, 0, 1` at `1, 0, −2` | holds | none |
| 1.2 (a) (M) ⇒ (C), (V_τ) | `τ < σ_a`; `a ≡ 1`, `z₀ = 0`; a continuation altered at `z₀` | series `0` on the strip forces `F ≡ 0`, contradiction with `a(n) ≠ 0`: no pair; every convex set containing `0` and a half-plane contains `1`: no pair, (V_τ) holds for `n = 0` and `n = 5`; normal form has order `n` | holds | none |
| 1.2 (b) | `a ≡ 0` on `n ≥ 1`; prime indicator at `z₀ = 2` | all three readings false (order `∞`); (C) holds with `n = 0`, (M) fails (`log 1/(s−1)` growth) | holds | none |
| Conventions, 2.1 | 11a1 at `2`, `11`; `(5, 5)` | 5 points mod 2, `a₂ = −2`; factor at `s = 2`: `8/13`, `121/120`; inverse of `1 + 2T + 2T²`: `1, −2, 2, 0, −4`; `25 + 5 = 30 = 125 − 25 − 50 − 20` | holds | none |
| 2.2 | `E.LSeries` for 11a1; cut-off function | `Σ 1/p` over `p ≡ 1 (mod 5)` diverges, so junk `0` on `Re s < 1`; not entire | holds | none |
| 2.3 `Upper ∧ Lower ⇒ RI`; Check 1 | `m = r`; `rk = ℵ₀` | `r ≤ rk ≤ r`; with `rk = ℵ₀`: `Lower` true, `Upper` false, `RI` false | theorem holds; Check false | R01 |
| 2.4 (a)–(d) | `W` singular; `rk` finite | §3.7 undefined for singular `W`; `toNat` of a finite order equals `frk`; `τ = 3/2 ≥ σ_a` | holds for elliptic `W` | C02 |
| 3.1 | 11a1, 32a2 at `2`, 37a1 at `37`; slash without determinant | `c(4) = 4 − 2 = 2`, `c(121) = 1`; `t₂ = 0`, `v₂ = 5`; `t₃₇ = −1`, `v₃₇ = 1`; `W_N² = −N·I` acts by `N²·N^(−2) = 1`; `(f∣[2]W_N)(z) = N·(Nz)^(−2) f(−1/(Nz))`; the variant gives `f = N²f` | holds | none |
| 3.2 | `q ∣ M`, trivial character | `v_q(M) = max(1, 0) = 1` | holds | none |
| 4.1 | `y = 1`, `y = 2`; `σ = 1` | left `1`, right `C`; `2 − log 2 ≈ 1.307`, `√2·(1.693)² ≈ 4.054`; `abs(θ − y) ≤ (log 4)y` | holds | none |
| 5.1 (a), (b) | 37a1 with `−L′/L`; simple pole; `rk` infinite | limit `−1 < 1/2`; limit `−1`, clause `r = 0`, `c = −1/2` fails; every `r ≤ r₀` impossible | holds | none |
| 5.2 | `s = 0, −k`; 11a1 | `Λ(−k) = wΛ(2 + k) ≠ 0` while `1/Γ(−k) = 0`; `√11/(2π) ≈ 0.5279`, `× 0.2538 ≈ 0.1340` | holds | none |
| 5.3 | equivalence with "`P(1/2)` ⇒ `Rad` for every `E`" | `Rad ⇒ RB ∧ ZF` by 5.1 (a); converse with `R = L` | holds | C01 (wording) |
| 5.4 | 37a1 | `(8y + 4)² = (4x)³ − 16(4x) + 16`; `4(−16)³ + 27·16² = −9472`; `(0, 0) ↦ (0, 4)` | holds | none |
| 6.1, 6.2, 6.3 | `m = 0`; `y² = x³ + x/16 + 1/64`, `D = 2` | empty family; `u = 1/2`: `a₄·16 = 1`, `a₆·64 = 1`; `u = 2`: `1/256` | holds | C03 (locator) |
| Summary headlines | each bullet against 1.2, 3.1–3.2, 4.1, 6.3 | same hypotheses as the sections; the fourth bullet's second hypothesis is the conclusion of 5.4 and the deduction is 6.1, 6.2, 6.3 (a) with 4.1 (c) | holds | none |

**Duplication audit.** By object, in the pinned libraries and in the roadmaps on main and at the open heads: no statement of a meromorphic-order reading of an L-series against `IsContinuationOn`; no Euler product of `E/ℚ` as a `HasProd` over `Nat.Primes` with the `ℚ_p` polynomials (Tau Ceti's `EllipticCurve/LFunction` folder has multiplicativity only; EllipticCurvePeriodsAndModularParametrizations §3.2 is over the primes of `𝓞_K`); no cusp form on `Γ₀(N)` with the coefficients of `E` stated without a newform; no prime count with one constant on `[1, ∞)` (RiemannHypothesisStatementsAndConsequences §9.9 and GeneralizedRiemannHypothesisFromWindowBounds §6.4 are `O`-bounds). The name `HasMeromorphicContinuation` in LFunctions is a different notion (a field of its L-function records) and is not restated. Sections 2.1 and 4.1 are stated here as sections of their own with the sentence saying where they belong; no gap token and no "must provide" line remains. No id cited here is dropped by an open pull request; no other open pull request changes this roadmap.

Overlap check: read EllipticCurveModularity, RiemannHypothesisStatementsAndConsequences, CMRankZeroConverse (and EffectiveClassNumbers, SelbergClassZeros by search); nothing shared.

**Completeness.** Six layers, each with Examples and Dependencies; 16 sections with hypotheses and locators; the organisation is by the mathematics (continuation, the curve's L-function and statements, modularity, primes, joints, deduction) and the order is forced by the needs lines (2 needs 1; 3 needs 2.1; 5 needs 2.2, 3.1, 4.1; 6 needs 2–5).

**Headline theorems.** The bridge (1.2, 2.4), modularity in coefficient form (3.2), the prime count (4.1 (a)), the rank equality from the joint statements (6.3 (b), (c)). A design has no `Suggested.lean`; every carrier named is at the pins, so each is statable at the package stage.

Downstream use: `HM_ℚ(E)` implies `WeierstrassCurve.WeakBirchSwinnertonDyer E`, 4 clauses: `E` elliptic over `ℚ` → Mathlib; `HM_ℚ(E)` → 2.3 on Mathlib `Meromorphic`, `meromorphicOrderAt`, `Module.finrank`; the existence field → 1.2 (a), the pair `(F, ℂ ∖ P)`; the universal field with `Module.finrank` → 1.2 (a) at `z₀ = 1`, `n = frk(E)`, on the coefficient sequence `(↑) ∘ E.LFunction` that `E.LSeries` unfolds to.

Downstream use: the rank equality from the two joint statements, 7 clauses: `P(1/2)` → 4.1 on `Chebyshev.theta`; L-function of `E` → 2.2 on `HasProd`, `localPolynomial`, `Differentiable`; `RB`, `ZF`, `Rad` → 5.1 on `Module.rank`, `analyticOrderAt`, `deriv`; modular in coefficient form → 3.1 on `CuspForm`, `Gamma0`, the slash; `W_(A,B)` and "carried to" → Conventions on `WeierstrassCurve.VariableChange`; `RI`, `HM` → 2.3; the two weak predicates → Tau Ceti and EllipticCurvePeriodsAndModularParametrizations §3.7.

Source independence: 10 passages compared with 4 sources, none shared beyond what the mathematics forces (the four branches of the local polynomial, the phrase for the rank equality); largest share OAI26lib, 19 of 39 locators; contents compared with OAI26lib (its folders `BSD`, `EllipticRank`, `RankCircuits`) and with the part and chapter headings of OAI26BSD read at Chapters 12–16: independent.

Research link: the headline is the rank part of the Birch–Swinnerton-Dyer conjecture in the forms of OpenAI's 2026 manuscripts and Lean library (OAI26BSD Theorems 1.1–1.3, OAI26lib `MainStatement`), tied to the theorem of Gross, Zagier and Kolyvagin in analytic rank at most one; rests on the sources read and the README's Checks.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26BSD, OAI26RHE, OAI26lib and OAI26CC, all in github.com/openai/math and none refereed. Field: number theory. No author of a source matches the pull request's author. The lowest rung uses declarations at the pins.

## Not verifiable

- Whether Lean accepts the library's proofs of `Arithmetic`, `LowerShort` and `modularity`: the files were read as text, not built; the roadmap relies on none of them.
- The manuscript's proofs (Parts I and II): only the statements and the pages cited were read.
- The numerical values `L(11a1, 1) ≈ 0.2538` and the analytic ranks of 389a1 and 5077a1: taken from EllipticCurvePeriodsAndModularParametrizations §3.4 and its worked examples, not recomputed.
- The independence of `(−1, 1)` and `(0, 0)` on 389a1: both points checked to lie on the curve; independence not computed.
- Ownership against the sibling board package on tent sums: only its target text could be read here, not its design.

Automatic checks set aside as false positives: the nine names reported as found nowhere in the pinned libraries (`Atlas.StrongAt`, `HW.EllipticRH`, `Join.LowerShort`, `Join.MainStatement`, `Radial.ellipticRH`, `Radial.rankBound`, `Rat.weakBSD`, `NumberField.WeakBSD`, `WeierstrassCurve.Affine.Rat.weakBSD`) are declarations of the sources OAI26lib and OAI26CC, cited as such on source lines, and each is in the file named.

## Source issues

- none

## For the human reviewers

- A board package at the target stage, TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, lists as its own the Euler product over rational primes, the L-function of `E` and the zeros equivalence, which 2.1, 2.2 and 5.2 state here; it is not citable yet, so one owner must be chosen.
- The unconditional form 6.3 (b) rests on GeneralizedRiemannHypothesisFromWindowBounds §5.2, which states `RiemannHypothesis` as a theorem of a formal proof; 6.3 (c) is the form with `P(1/2)` as a hypothesis.
- OAI26CC `BSD.lean` carries an Apache-2.0 header of The Formal Conjectures Authors with a line saying the file was modified (OAI26CC lines 6–20); the README cites it by declaration name only.
- All four sources are unrefereed and machine-written (the manifest says so); the scope rests on maintainers' decision 1 alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ed4b71f2aed210af7798b9d9a7154e622a93b702", "job": "REV-DESIGN-RankAndOrderOfVanishingForRationalEllipticCurves", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
