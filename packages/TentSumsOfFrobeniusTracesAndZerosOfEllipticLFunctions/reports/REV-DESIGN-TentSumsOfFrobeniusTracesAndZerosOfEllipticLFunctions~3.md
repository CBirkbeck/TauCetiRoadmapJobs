<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40337#issuecomment-7891030279 -->
Review (claude) of d919f58

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails for two headlines: the tent criterion and the symmetric-power statement are carried only by OAI26RHE, an unrefereed preprint; its Lean guide, read again this round, says the symmetric powers are not formalised, and the two Lean files read hold no tent sum, so maintainers' decision 1 is not shown to cover them. Layer 5 rests on refereed work: Mestre, Compositio Math. 58 (1986), read on Numdam; Suzuki, Int. J. Number Theory 21 (2025), and Bober, ANTS X (2013), venues from the manifest.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 passages compared with 4 sources (OAI26RHE, OAI26lib, Mes86, Suz22), none shared beyond formulas, standard names and runs of four or five words (the parenthesis on the unitary normalisation in 6.1 is the closest); Bob13 was checked for its locators only; largest share OAI26RHE, 20 of 31 locators; contents compared with OAI26RHE: independent (the roadmap uses its Sections 1.1–1.2 and 11.3–11.5; the source proves its explicit formula before the deduction, the roadmap after it, and Layers 2, 3 and 5 have no section of the source as counterpart).

**Research link:** Layers 4 and 6 are the deduction of Theorems 1.1 and 1.3 of OpenAI (2026) from its bound (1.2); Layer 5 is the explicit formula of Mestre (1986) and the second primitive of Suzuki (2022, published 2025), used by Bober (2013) to bound analytic ranks. Rests on the README and on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the tent criterion and the symmetric-power statement rest on an unrefereed preprint, and its Lean guide says the symmetric powers are not formalised. The design is accepted: the finding of the second round (a false inequality in a test of the plan) and its four smaller remarks are all repaired, and the repaired passages, recomputed here, are correct. I found no false statement, no missing hypothesis and no unsound dependency in the fifteen sampled targets, the headline theorems or the rest of the text. There are three small corrections and one format note, none blocking; the package stage can apply them.

## Repairs of the second round

| remark | state | the repaired passage |
|---|---|---|
| F01 (P2), a plan test of 1.2 asserted `−4 log 2 > 2√2 log 2` | repaired | `design/plan.json`, target 1.2, test `degree_factor_needed`: "Over ℚ(√17): \|Λ_W(2)\| = 4 log 2 > 2√2 log 2 (Λ_W(2) = −4 log 2), so the bound needs [K:ℚ]" |
| C01, the first Check of 4.2 said the one-sided identity fails for every width above `log 2` | repaired | 4.2, first Check: "the one-sided Laplace identity fails when the weight at `2` is nonzero, as for 11a1, whose weight at `2` is `−log 2` (3.1, 3.2). It need not fail otherwise: for `y² = x³ − x` the weights at `2`, `3` and `4` vanish … the first nonzero one is `Λ_E(5)/5 = −(2/5) log 5`, and the identity holds for every `h ≤ log 5`" |
| N01, Dependencies of Layer 5 listed less than the needs lines | repaired | "5.5 needs 2.2, 4.1, 4.2, 5.2–5.4 and EllipticCurveModularity Layer R29.6. 5.6 needs 5.1–5.3. 5.7 needs 2.2, 5.4 and 5.6"; Layer 1: "1.3 needs 1.1, 1.2, EllipticCurvePeriodsAndModularParametrizations §3.2 and EllipticCurveModularity Layer R29.4" |
| N02, locator of 1.1 | repaired | 1.1 and 1.3: "OAI26RHE Section 1.1, pp. 2–3" |
| N03, "an entire completion of order at most one" in the Summary | repaired | "a functional equation, and a completed function with no pole and of order at most one" |
| question on 6.3 | answered in the text | 6.3, second bullet: "`RiemannHypothesis`, which GeneralizedRiemannHypothesisFromWindowBounds §5.2 states as a theorem (the first bullet does not use it)" |

The repaired patterns were looked for in the rest of the design: a signed value compared with a bound (none left in the 57 tests of the plan or in the Checks), a "fails" that holds only for some curves (none), a Dependencies paragraph shorter than its needs lines (all six layers now agree with their needs lines).

## C01 — Section 1.2 gives no source locator, although the plan and the manifest record one

A reader of 1.2 cannot tell where the expansion of `−L′/L` comes from, and every other section of Layers 1 to 6 ends its statement with a locator. The plan has "OAI26RHE Section 1.1, expansion of −L′/L (p. 3)" for 1.2 and the manifest lists 1.2 under OAI26RHE, but the README's 1.2 (the statement, its route, the Checks, the needs line) has no parenthesis with a source. The source at that place (OAI26RHE line 109–115, printed p. 3) states the expansion over `ℚ` only, in the variable `u = s − 1/2`; Bob13 (arXiv v1) Section 2.1, equation (1), gives the coefficients `(α^m + β^m) log p` over `ℚ` as well.

The smallest change: after the route of 1.2, a line such as "(OAI26RHE Section 1.1, p. 3, for the expansion over `ℚ`; the form over a number field is derived here from EllipticCurvePeriodsAndModularParametrizations §3.2.)".

## C02 — The route of the unit planned for ZerosOfLFunctions quotes its integral bound in the form that the supplier's own Check of §3.1 rules out

The supplier contract "From TauCetiRoadmap.ZerosOfLFunctions" gives the route of the finite-order unit with "`∫_1^∞ u^R e^(−cu) du/u ≤ c^(−R) Γ(R)` with Stirling", with no range for `R`. At `R = 0` the left side is `∫_1^∞ e^(−cu) du/u > 0` while `Γ` has its pole (and Mathlib's `Γ(0)` is `0`), so the bound is usable only for `R > 0`. ZerosOfLFunctions §3.1, which the route says it follows, states `∫_1^∞ u^R exp(−c u^α) du/u ≤ c^(−(R+1)/α) Γ((R+1)/α)/α` for every `R ≥ 0`, and its first Check says that "using `Γ(R/α)` instead would hit the pole at `R = 0`". The unit is to read as part of the supplier, so it should not carry the variant the supplier warns against.

The smallest change: quote the supplier's bound at `α = 1`, `∫_1^∞ u^R e^(−cu) du/u ≤ c^(−(R+1)) Γ(R + 1)` for `R ≥ 0` (majorise `u^R` by `u^(R+1)`); at `R = 0` it reads `∫_1^∞ e^(−cu) du/u ≤ 1/c`, which holds. The statement of the unit is not affected.

## C03 — The second bullet of 4.1 stands under "Prove" but says only "of size `2 K_h(1/2) e^(d/2)` by the prime number theorem", with no exact statement and no prime number theorem on the needs line

An implementer cannot tell whether this bullet is a target or commentary: "of size" fixes no quantifier, and the needs line of 4.1 lists Chebyshev's bound only. If an asymptotic is meant, it is `Σ_p (log p) · 2 p^(−1/2) τ_h(d − log p) ~ 2 K_h(1/2) e^(d/2)` as `d → ∞`, and it needs Mathlib's prime number theorem (`tendsto_theta_div_atTop` in `NumberTheory/LSeries/WeakPNT.lean`, which exists at the pin). If it is commentary on why the hypothesis is strong, it belongs outside the list of things to prove.

Would the author state the asymptotic with its limit and add the Mathlib theorem to the needs line, or move the sentence after the list as a remark? Either is true; the bound `2h (log 4) e^h` of the first bullet is unaffected.

## N01 — 2.2 and 4.1 cite EllipticCurves Layer 7 for the equality of the L-functions of isogenous curves; the pinned Tau Ceti proves it (`TauCeti.Isogeny.LFunction_eq` in `TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Isogeny.lean`, over every number field), and naming it beside the layer would save a reader the search.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies (1.3) | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes, on main | yes: `W.LSeries s = ∏' 𝔭 (localPolynomial_𝔭(N𝔭^(−s)))⁻¹` and `W.LSeries s ≠ 0` for `Re s > 3/2`, over every number field | changed passage; already on the needs line of 1.3 |
| Layer 5 Dependencies (5.5) | EllipticCurveModularity Layer R29.6 | yes, on main | yes: the entire completed function with `Λ(E, s) = w_E Λ(E, 2 − s)`, `w_E = ±1` | changed passage |
| 6.3, second bullet | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes, on main (nested under RiemannHypothesisForDirichletLFunctions) | yes: "`riemannHypothesis`: `RiemannHypothesis`, a theorem of …" | changed passage |
| 1.2, 4.3 (Checks) | EllipticCurveModularity Layer R29.6 | yes, subsections "Elliptic coefficient summability" and "Quadratic base change factorization" | yes: the local polynomials `P_𝔭(E_K, T)` and the product `L(E, s) L(E^K, s)` | |
| 1.3, 2.1 | EllipticCurveModularity Layers R29.3 and R29.4 | yes | yes: R29.4 has "Prove the completion-to-p-adic transport here" with `padicEquiv` and `padicIntEquiv` | |
| 2.1, 4.3 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes: `IsContinuation W U F` on an open convex `U` containing `{Re s > 3/2}` and `1`; `Set.univ` and `{Re s > σ}`, `σ < 1`, qualify | |
| 5.5 (Check) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | heading "Analytic rank, leading coefficient, …" read | Check use |
| 1.1; 2.2, 4.1 | EllipticCurves Layers 3 and 4; Layer 7 | yes | yes: Hasse bound and zeta function (Layer 3), reduction over local fields (Layer 4), "isogenous curves have the same local Euler factors, hence the same `L`-function" (Layer 7) | see N01 |
| 2.2, 5.4 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes: zero-free half-planes | |
| 5.3, 6.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes: the hypothesis of a record as positive order of `d.completed`; the uncompleted form under shifts of real part at least `−1/2` | |
| 5.4 | ZerosOfLFunctions Layer 3 | the layer yes; its units are §§3.1–3.5, and §3.1 covers the Dedekind and Hecke records only | not yet: the finite-order unit is the addition the plan records | the id `3.6` is free; the README of ZerosOfLFunctions names no `3.6` and no Fricke completion |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes: the newform analytic conductor | `11 · 4 · 5 = 220` |
| 5.4 | LFunctions Layer 0 | yes | yes: `NormalizationTranslation` at weight `w` | |
| 6.1, 6.2 | ModularityAndLanglandsExtensions §4.17 | yes | yes: `Λ(Sym^n E, s) = N_n^(s/2) γ_n(s) ∏_p L_p(Sym^n E, s)` with Weil–Deligne factors at all primes; Checks "`n = 1`" and "`γ₂(s) = Γ_ℝ(s) Γ_ℂ(s)`" | |
| Scope | ModularityAndLanglandsExtensions §4.13; ModularityAndLanglandsExtensionsPartII §§13.13 and 14.6; SatoTateGroups §§10.6–10.7; RiemannHypothesisStatementsAndConsequences §§8.4a and 9.5; AnalyticNumberTheoryPartI §1.8; ArithmeticDirichletSeriesPartII §0.1; ZerosOfLFunctions §§0.1, 5.5 and 8.4; PositivityOfDirichletSeriesWithKernels Layer 6 | each heading found on main | comparison or pointer only | not suppliers of a statement |

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| plan test of 1.2 (repaired) | 11a1 over `ℚ(√17)`, `2` split | `\|Λ_W(2)\| = 4 log 2 = 2.7726`; `2√2 log 2 = 1.9605`; bound of 1.2 at degree 2: `4√2 log 2 = 3.9210` | `1.9605 < 2.7726 ≤ 3.9210` | none |
| 4.2 first Check (repaired) | `y² = x³ − x` over `𝔽_5`; 11a1, `h > log 2` | `x = 0, 1, 4` give one point each, `x = 2, 3` two each, with infinity `8`, so `a_5 = −2` and `Λ_E(5)/5 = −(2/5) log 5 = −0.6438`; `a_3 = 0` (`3` inert in `ℚ(i)`), additive at `2`; the next weight after `5` is at `7` or `9`, so tents with weight lie in `[0, ∞)` iff `h ≤ log 5`. For 11a1, on `(log 2 − h, min(0, log 3 − h))` only the tent at `2` is present, value `−(log 2) τ_h(d − log 2) < 0` | holds for `h ≤ log 5`; fails for 11a1 | none |
| Summary, the converse (repaired) | `ζ`; `d_E` | `riemannZetaData` has a pole and tent sums `~ K_h(1/2) e^(x/2)`, excluded by "no pole"; `d_E` has polar divisor `0` | agrees with 5.3 | none |
| 6.3 second bullet (repaired) | `Q_m` at `0`, `1`; `m = 4` | `Q_m(1) ≠ 0` by the first bullet, `Q_m(0) = ε_m Q_m(1)`; `Λ(Sym^m E, s) = Q_m(u) Λ_0(u)^(e_m)`, zeros of `Λ_0` on `Re u = 1/2` by the cited theorem, poles at `u = 0, 1`, that is `s = m/2, m/2 + 1` (`2` and `3` at `m = 4`) | holds | none |
| 1.1 (used by 1.2) | 11a1 at `2`; inert `2` in `ℚ(√5)` | `P = 1 + 2X + 2X²`: `a = (−2, 0, 4, −8)` by `a_(j+1) = a·a_j − q·a_(j−1)`; `c = (1, −2, 2, 0, −4)`; Newton at `j = 2`: `4 + 0 = 2·2`; counts `5, 5, 5, 25`; over `𝔽_4`: `P = 1 + 4X²`, `a_2 = −8`, `b_2 = −2` | agree | none |
| 1.2 (sampled) | `n = p^k`, primes of degree `f`; `ℚ(√5)`, `n = 2, 16` | `Σ_𝔭 f log p · 2 p^(k/2) ≤ 2[K:ℚ] Λ(n) √n`; `Λ_W(2) = 0 = −2 log 2 + 2 log 2`; `Λ_W(16) = (log 4)(−8) = −16 log 2 = −8 log 2 − 8 log 2` | holds | C01 (locator) |
| 2.2 (sampled) | zero at `1.1 + it`; `L` at `−n`; uniqueness in 2.1 | reflects to `0.9 − it`; `L(−n) = 0` since `1/Γ` vanishes and `Λ(−n) = wΛ(2 + n) ≠ 0`; `(N′/N)^(s − 1) = w/w′`, and `4^(s − 1)` is `1` at `1`, `4` at `2` | the statement must read `Λ`; `N` is determined | none |
| 3.1 (sampled) | `x = 0`; indicator of `2`; zeros of `K_h` | `h − 0 + 0 = τ_h(0)`; `h = log 2`: `τ_h(−log 2) = 0`; `h = 1`: `1 − log 2 = 0.3069 > 0`; `sinh(hz/2) = 0` iff `z = 2πik/h` | agree | none |
| 3.2 (sampled) | indicator of `1` at `z = 0`; majorant | one-sided `h²/2`, bilateral `h² = K_h(0)`; `Σ \|a(n)\| ∫ τ_h(d − log n) e^(−dσ) dd = K_h(σ) Σ \|a(n)\| n^(−σ)` | one-sided form needs `a(1) = 0`, `h ≤ log 2`; bilateral needs neither | none |
| 3.3 (sampled) | `a = 0`; `a(n) = Λ(n)/√n` | `Φ = G = 0`; `T ≈ ∫ e^(u/2) τ_h(d − u) du = K_h(1/2) e^(d/2)`, integrable against `e^(−εd)` iff `ε > 1/2` | `σ₁ = 1/2` exactly, the pole of `−ζ′/ζ(z + 1/2)` | none |
| 3.4 (sampled) | `a = ∓Λ(n)/√n`; `a = 0`; order `k ≠ 0` | `F = 1/ζ(z + 1/2)`: zero at `1/2`, `T ≤ 0`; `F = ζ(z + 1/2)`: pole, `T ≥ 0`; constant `F`: order `0`; `−logDeriv((z − z₀)^k g)` has residue `−k` | two-sided hypothesis needed and sufficient | none |
| 4.1 (touched by C03) | squares, general `d`; 11a1 at `2` | `2h · θ(e^((d+h)/2)) e^(−(d−h)/2) ≤ 2h (log 4) e^h` (`3.84` at `h = log 2`); weight `(log 2) 2^(−1/2)(−√2) = −log 2`, contribution `−(log 2)²` at `d = log 2`, `0` at `d = 0` | first bullet holds | C03 |
| 4.2 (headline, sampled) | hypotheses of 3.4 | `a(1) = 0`; `\|Λ_E(n)/n\| ≤ 2Λ(n)/√n`, so `σ_a = 1/2`, `σ₁ = 0`; `F(z) = L(1 + z)` entire, nonzero for `Re z > 1/2` | 3.4 applies; 2.2 concludes | none |
| 4.3 (sampled) | `K = ℚ`; `ℚ(√5)` | `\|Λ_W(n)/n\| ≤ 2[K:ℚ]Λ(n)/√n`, `σ_a = 1/2`; `T_(W,h) = T_(E,h) + T_(E⊗χ,h)` by linearity | holds; `{Re s > σ}`, `σ < 1`, is a continuation domain of the supplier | none |
| 5.2 (sampled) | `ζ`; one term; `h = log 2` | pole of order `−1` at `1` gives `+K_h(1/2) e^(x/2)`; `∫_ℝ τ_h(x − t) e^(ut) dt = K_h(u) e^(ux)` for `x ≥ h`; `K_h(u) e^(ux) = (e^(u(x+h)) − 2e^(ux) + e^(u(x−h)))/u²`, at most `4/\|u\|²` for `Re u ≤ 0`; `16 sinh²((log 2)/4) = 0.48528`, `h² = 0.48045` | sign and bounds agree | none |
| 5.3 (sampled) | orders; shift `−1/2`; the pinned equivalence | `ord continuedL = ord completed − ord γ ≥ 0` with real part at most `1/2`; shift `−1/2` gives `r = r₀ + 1`; the library theorem asks `−(1/2) ≤ μ.re` for every shift, as the statement does | (v) ⇒ (i) and (i) ⇒ (ii) hold | none |
| 5.4 (sampled) | normalisation; functional equation; 11a1 | `N^(s/2) · 2(2π)^(−s−1/2) Γ(s + 1/2) L(E, s + 1/2) = 2N^(−1/4) Λ(s + 1/2)`; `Λ(3/2 − conj s) = w conj Λ(s + 1/2)`; `a_1 · 1 = 1`; `11 · 4 · 5 = 220`, `11 · 3.5 · 4.5 = 173.25` | agree | none |
| 5.5 (headline, sampled) | pair `1 ± iu`; trivial zero `n` | `K_h(±iu) = (2 sin(hu/2)/u)²`; pair `−(4/u²)(1 − cos uh) cos ux`, at most `8/u²`; `K_h(−n) e^(−nx) < e^(−n(x − h))/n² ≤ 1/n²` | bound `8 Σ m_u/u² + π²/6` | none |
| 5.6 (sampled) | transforms; `κ`; `A₀` | `D(z) = −r/z + κ − Σ ord_w (1/(z − u) + 1/u)`; `(1/(z − u) + 1/u)/z² = 1/(uz(z − u))`, inverse `(e^(ux) − 1)/u²`; so `−R = (r/2)x² − κx + B`; `f(1/2 + t) = −conj f(1/2 − conj t)` gives `A₀ = −conj A₀`; sign of the linear term agrees with Suz22 (4.2) | agree | none |
| 5.7 (headline) | 11a1 | `logDeriv Λ` odd about `1`, so `L′/L(1 + z) = r/z − (1/2) log N + log 2π − ψ(1) + O(z)` and `−κ = log(2π/√N) + γ`; `1.837877 − 1.198948 + 0.577216 = 1.216145` | agrees with OAI26RHE (1.1) | none |
| 6.1 (sampled) | `m = 2`, 11a1 at `2`; `y² = x³ − x` at `3`, `m = 4`; multiplicative prime | `1 + 2 cos(3π/2) = 1 = 4/2 − 1`; `1 − 1 + 1 − 1 + 1 = 1 = e_4`; kernel of monodromy on `Sym^m` of the special representation is the line with root `(a_p/√p)^m` | agree, also with OAI26RHE p. 977 | none |
| 6.3 (headline, sampled) | `m = 1`; gamma shifts | `c_1(p^j)/√(p^j) = (log p) p^(−j/2) b(p^j)`; shifts `(m − 2k)/2 ≥ 1/2` and `ϵ ∈ {0, 1}`, all `≥ −1/2` | 5.3 applies to `d_m` | none |
| the unit planned for ZerosOfLFunctions Layer 3 | `R = 0`; `R > 0` | `∫_1^∞ e^(−cu) du/u > 0` against `Γ(0)`; for `R > 0`, `∫_1^∞ u^(R−1) e^(−cu) du ≤ c^(−R) Γ(R)`; the supplier's form `c^(−(R+1)) Γ(R + 1)` holds for `R ≥ 0` | statement true; route to be quoted in the supplier's form | C02 |

## Mechanical checks

Dependency check: `candidate: TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)` and `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

This lane does not elaborate, and a design has no `Suggested.lean`: no Lean was run, and the one-tactic probe does not apply.

Overlap check: read RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds, AnalyticNumberTheoryPartI, WeilPositivityAndLiCriterion and SelbergClassZeros; shared object: the explicit formula for a test function, owned in general by AnalyticNumberTheoryPartI §1.8 and for Dedekind zeta functions by ZerosOfLFunctions §8.4, with the tent form on L-function records owned here and the difference stated in the scope; nothing else shared.

Source independence: 20 passages compared with 4 sources (OAI26RHE, OAI26lib, Mes86, Suz22), none shared beyond formulas, standard names and runs of four or five words (the parenthesis on the unitary normalisation in 6.1 is the closest); Bob13 was checked for its locators only; largest share OAI26RHE, 20 of 31 locators; contents compared with OAI26RHE: independent (the roadmap uses its Sections 1.1–1.2 and 11.3–11.5; the source proves its explicit formula before the deduction, the roadmap after it, and Layers 2, 3 and 5 have no section of the source as counterpart).

Research link: Layers 4 and 6 are the deduction of Theorems 1.1 and 1.3 of OpenAI (2026) from its bound (1.2); Layer 5 is the explicit formula of Mestre (1986) and the second primitive of Suzuki (2022, published 2025), used by Bober (2013) to bound analytic ranks. Rests on the README and on the sources read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for two headlines: the tent criterion and the symmetric-power statement are carried only by OAI26RHE, an unrefereed preprint; its Lean guide, read again this round, says the symmetric powers are not formalised, and the two Lean files read hold no tent sum, so maintainers' decision 1 is not shown to cover them. Layer 5 rests on refereed work: Mestre, Compositio Math. 58 (1986), read on Numdam; Suzuki, Int. J. Number Theory 21 (2025), and Bober, ANTS X (2013), venues from the manifest.

## Verified sound

- The five repairs and the answered question, each read in the README and the plan (table above).
- All 15 sampled targets against their locators, in the texts. OAI26RHE: the completed function and Theorem 1.1 (p. 1); Section 1.1, Definition 1.2 with `Λ_1(u) = 2N^(−1/4) Λ(E, u + 1/2)`, Theorem 1.3 and the paragraph after it (p. 2); the expansion of `−L′/L`, `b(p^j)` and Corollary 1.4 with (1.1) (p. 3); (1.2) (p. 4); the overlap length, the remark that one width suffices and that only `j = 1` needs cancellation (p. 6); (1.3) and the paragraph after Figure 1 (p. 7); the paragraph on inputs (p. 15); Lemma 3.20 (p. 121); Proposition 9.40 (p. 923); Lemma 11.11 (p. 970); the definition of `b` before Definition 11.12 (p. 972); Lemma 11.13 with (11.8)–(11.10) and its proof (pp. 973–974); Lemma 11.15 with (11.11) (p. 974); Definition 11.16 (p. 975); Theorem 11.17 (p. 976), the bound on the roots and (11.12) (p. 977), the transform of the triangle and the proof of Corollary 1.4 (p. 978). Printed page numbers equal page positions. OAI26lib: `HW.localFactor`, `HW.Euler`, `HW.IsLFunction`, `HW.IsCompletion`, `HW.EllipticRH`, `CompletionExistence` in `Arithmetic.lean`; `IsLFunction.unique` and `IsCompletion.zero_iff` in `Radial.lean`. Mes86: Section I.2 with its conditions (i)–(iii) on printed pp. 212–215, Section II from p. 215. Suz22: condition (S5′) in Section 2.1 (the series starts at `n = 2` and converges absolutely for `Re s > 1`, as 5.1 asks), Theorem 4.1 with (4.2)–(4.6). Bob13 (arXiv v1): Section 2.1, equation (1), Lemma 2.1 with equation (2), equation (3).
- The supplier gap of the plan (`finite-order-cusp-form-completion`) is a planned addition, not a gap in the text: the README has no gap token and no "must provide" line, and cites the unit by its title in ZerosOfLFunctions Layer 3. The unit belongs there (beside §3.1, same split-Mellin estimate), is stated for every arithmetic subgroup, weight and level, and nothing on main, at the open heads or in the pinned libraries states a growth bound for `CuspForm.frickeCompletedL` (searched by object; `differentiable_frickeCompletedL` needs `Γ.IsArithmetic`, which the unit assumes). At the package stage it takes the id `3.6` and the citations by title become that id.
- Library declarations opened at the pins. Mathlib: `WeierstrassCurve.localPolynomial` (`AlgebraicGeometry/EllipticCurve/LFunction.lean`; the four forms `1 − aX + qX²`, `1 − X`, `1 + X`, `1`, on the minimal model), `localPowerSeries`, `LFunction`, `LSeries`; `logDeriv_tprod_eq_tsum`; `Chebyshev.theta_le_log4_mul_x` (for `0 ≤ x`); `meromorphicOrderAt_eq_int_iff`, `meromorphicOrderAt_comp_add_const_eq_meromorphicOrderAt`, `MeromorphicOn.meromorphicOrderAt_ne_top_of_isPreconnected`; `Complex.Gamma_zero`, `Complex.Gamma_ne_zero_of_re_pos`, `Complex.Gamma_neg_nat_eq_zero`, `Complex.differentiable_one_div_Gamma`, `Complex.digamma_one`; `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`; `LSeries_analyticOnNhd`; `ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div`; `MeasureTheory.integral_tsum`; `completedRiemannZeta_one_sub`; `padicEquiv` and `padicIntEquiv` in `NumberTheory/Padics/HeightOneSpectrum.lean`. Tau Ceti: `HasLaplace` (default measure `volume.restrict (Ioi 0)`), `HasLaplace.unique`, `differentiableOn_of_hasLaplace_re_gt`, `HasLaplace.fourierIntegral_probChar_eq`, `MeasureTheory.Integrable.ae_eq_of_fourier_eq`; `OrderLE`, `hadamard_of_orderLE_one`, `OrderLE.logDeriv_eq_add_tsum`, `OrderLE.summable_divisor_toNat_mul_norm_inv_sq`; `AnalyticLFunctionData` (fields `coeff`, `conductor : ℕ+`, `gammaR`, `gammaC`, `rootNumber`, `completed`, `polarOrder`), `HasDirichletAgreement` (`coeff 1 = 1`, positive degree, agreement on `Re s > 1` with `N^(s/2)` outside the gamma factor), `HasMeromorphicContinuation`, `gammaFactor`, `continuedL`, `meromorphicOrderAt_continuedL`, `orderLE_poleClearedContinuedL` (needs `1 ≤ A`), `entireCompletion`, `GeneralizedRiemannHypothesis`, the `_of_shifts` equivalence (hypotheses `−(1/2) ≤ μ.re`), `riemannZetaData`, `riemannZetaData_generalizedRiemannHypothesis_iff`, `NormalizationTranslation`; `ZeroFreeRightOf` (order at most `0` right of `σ`); `meromorphicOrderAt_completedRiemannZeta_one`; `symPowerEulerFactor`; `frobeniusAngle`, `cos_frobeniusAngle`, `map_localPolynomial_eq_mul`, `hasse_bound`, `frobeniusTrace`; `CuspForm.frickeCompletedL` (the Mellin transform of `t ↦ f(it/√N)`), `differentiable_frickeCompletedL`. Every name the README cites was found in the file the supplier contracts name.
- Duplication by object: no other owner of tent sums, Frobenius power sums, elliptic von Mangoldt coefficients, completions of `L(E, s)`, the elliptic Riemann hypothesis, Euler sums of records or a growth bound for the Fricke completion, on main or at the open heads (searched for each by object); the pinned Tau Ceti has the isogeny invariance of the L-function (N01) and nothing else of this roadmap's statements.
- Organisation: the layers are named by their mathematics and ordered by their dependency lines (3 needs nothing elliptic; 4 needs 1–3; 5 needs 3 and, for 5.4 on, 1, 2 and 4; 6 needs 1 and 5); no sentence says the roadmap follows a source. No process words, pull-request numbers or machine paths in the README, the plan or the manifest.
- Downstream use: 4.2 (the second headline of the Summary), 9 clauses: `E` → Mathlib `WeierstrassCurve ℚ` with `IsElliptic`; local polynomial → Mathlib `localPolynomial`; power sums → 1.1; `Λ_E` → 1.2, 1.3; tent sum → 3.1, 4.1; width `h ∈ (0, log 2]` → 3.2; completion → 2.1 with EllipticCurveModularity Layer R29.6; zero → Mathlib `meromorphicOrderAt`; conclusion → 2.2.
- Downstream use: 5.5 (the converse), 5 further clauses: record `d_E` → 5.4; order at most one → the unit planned for ZerosOfLFunctions Layer 3; explicit formula → 5.2; equivalence → 5.3 with RiemannHypothesisStatementsAndConsequences §9.3; rank `r` → order of `L` at `1`, 2.1.
- Downstream use: 6.3 (symmetric powers), 6 clauses: `Λ(Sym^m E, s)` → ModularityAndLanglandsExtensions §4.17 (no carrier at the pins); `e_m` → 6.1; `(CFE_m)` → 6.2, a hypothesis; record `d_m` → 6.2; tent hypothesis → 6.3; `RiemannHypothesis` → GeneralizedRiemannHypothesisFromWindowBounds §5.2.

## Not verifiable

- Whether the Lean development of OAI26lib holds tent sums in files other than `Arithmetic.lean`, `Radial.lean` and the guide: the rest of that repository was not read.
- The published numbering of Suz22 and Bob13: the arXiv versions the README cites were read.
- Ownership against board packages other than this one: the list of packages under review names none, and no other package text was read.
- Automatic checks set aside as false positives: the two Lean names reported as found nowhere, `HW.EllipticRH` and `HW.IsLFunction`, are declarations of the cited formal library OAI26lib, attributed to it in the text, and not names of this roadmap or of the pinned libraries.

## Source issues

- none

## For the human reviewers

- Scope: the headline targets of Layers 3, 4 and 6 are carried by OAI26RHE (unrefereed); the guide of its Lean development says the elliptic statement is formalised and the symmetric-power extension is not. Whether decision 1 covers the roadmap is yours.
- Licence: the notions of 2.1 and 2.2 follow `HW.IsCompletion` and `HW.EllipticRH` of openai/math (`lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean`, Apache-2.0 per the manifest); a later `Suggested.lean` should be compared with that file.
- Not tested: nothing; the text and contents of OAI26RHE, the source with the largest share, were read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d919f586e80509f780b85d1f328c75ad6578e371", "job": "REV-DESIGN-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~3", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
